import 'dart:convert';
import 'dart:io';

import 'package:appwrite_taskboard_server/app.dart';
import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:mocktail/mocktail.dart';
import 'package:routed_testing/routed_testing.dart';
import 'package:server_testing/server_testing.dart' hide when, verify;

import 'support/fakes.dart';

void main() {
  group('taskboard server', () {
    late TestClient client;

    setUp(() async {
      final engine = testEngine();
      client = TestClient(RoutedRequestHandler(engine));
    });

    tearDown(() async {
      await client.close();
    });

    test('GET /health returns ok', () async {
      final response = await client.get('/health');
      response.assertStatus(HttpStatus.ok).assertJson((json) {
        json.has('status').where('status', 'ok');
      });
    });

    test('OpenAPI spec is generated from route metadata', () async {
      final response = await client.get('/openapi.json');
      response.assertStatus(HttpStatus.ok);
      final spec = jsonDecode(response.body) as Map<String, dynamic>;
      final paths = spec['paths'] as Map<String, dynamic>;
      expect(
        paths.keys,
        containsAll([
          '/health',
          '/api/session',
          '/api/me',
          '/api/tasks',
          '/api/tasks/{id}',
        ]),
      );
      expect(paths.containsKey('/openapi.json'), isFalse);
      final patch =
          (paths['/api/tasks/{id}'] as Map<String, dynamic>)['patch']
              as Map<String, dynamic>;
      final params = patch['parameters'] as List<dynamic>;
      expect(
        (params.first as Map<String, dynamic>)['example'],
        '00000000000000000001',
      );
      expect(response.body, contains('Buy milk'));
      expect(response.body, contains('ada@example.com'));
    });

    test('GET /api/me without a token is unauthorized', () async {
      final response = await client.get('/api/me');
      response.assertStatus(HttpStatus.unauthorized).assertJson((json) {
        json.has('error').where('error', 'unauthorized');
      });
    });

    test('GET /api/me with a bad token is unauthorized', () async {
      final response = await client.get(
        '/api/me',
        headers: {
          'authorization': ['Bearer bad-jwt'],
        },
      );
      response.assertStatus(HttpStatus.unauthorized).assertJson((json) {
        json.has('error').where('error', 'unauthorized');
      });
    });

    test('CORS preflight from an allowed origin succeeds', () async {
      final response = await client.options(
        '/api/me',
        headers: {
          'Origin': ['https://taskboard-web.appwrite.network'],
          'Access-Control-Request-Method': ['GET'],
          'Access-Control-Request-Headers': ['authorization'],
        },
      );
      response
          .assertStatus(HttpStatus.noContent)
          .assertHeader(
            'access-control-allow-origin',
            'https://taskboard-web.appwrite.network',
          )
          .assertHeaderContains(
            'access-control-allow-headers',
            'authorization',
          );
    });

    test('actual cross-origin response carries CORS headers', () async {
      final response = await client.get(
        '/api/me',
        headers: {
          'Origin': ['https://taskboard-mobile-web.appwrite.network'],
          'authorization': ['Bearer good-jwt'],
        },
      );
      response
          .assertStatus(HttpStatus.ok)
          .assertHeader(
            'access-control-allow-origin',
            'https://taskboard-mobile-web.appwrite.network',
          );
    });

    test('GET /api/me with a valid token returns the profile', () async {
      final response = await client.get(
        '/api/me',
        headers: {
          'authorization': ['Bearer good-jwt'],
        },
      );
      response.assertStatus(HttpStatus.ok).assertJson((json) {
        json
            .has('id')
            .where('id', 'u1')
            .has('name')
            .where('name', 'Ada')
            .has('email')
            .where('email', 'ada@example.com');
      });
    });

    test(
      'exchanging a JWT for a session authenticates later requests',
      () async {
        final exchange = await client.post(
          '/api/session',
          '',
          headers: authHeaders(),
        );
        exchange.assertStatus(HttpStatus.created).assertJson((json) {
          json.has('email').where('email', 'ada@example.com');
        });
        final setCookie = exchange.headers['set-cookie']!.firstWhere(
          (c) => c.startsWith('routed_session='),
        );
        final cookie = setCookie.split(';').first;
        expect(cookie, startsWith('routed_session='));

        // No Bearer token: the Routed session cookie alone authenticates.
        final me = await client.get(
          '/api/me',
          headers: {
            'cookie': [cookie],
          },
        );
        me.assertStatus(HttpStatus.ok).assertJson((json) {
          json
              .has('id')
              .where('id', 'u1')
              .has('email')
              .where('email', 'ada@example.com');
        });

        final tasks = await client.get(
          '/api/tasks',
          headers: {
            'cookie': [cookie],
          },
        );
        tasks.assertStatus(HttpStatus.ok);
      },
    );

    test('task routes are gated without a token', () async {
      final response = await client.get('/api/tasks');
      response.assertStatus(HttpStatus.unauthorized).assertJson((json) {
        json.has('error').where('error', 'unauthorized');
      });
    });

    test('tasks can be created, listed, completed, and deleted', () async {
      final created = await client.post(
        '/api/tasks',
        '{"title":"Write tests"}',
        headers: {
          ...authHeaders(),
          'content-type': ['application/json'],
        },
      );
      created.assertStatus(HttpStatus.created).assertJson((json) {
        json
            .has('\$id')
            .where('\$id', '00000000000000000001')
            .has('title')
            .where('title', 'Write tests')
            .has('completed')
            .where('completed', isFalse)
            .has('userId')
            .where('userId', 'u1');
      });

      final listed = await client.get('/api/tasks', headers: authHeaders());
      listed.assertStatus(HttpStatus.ok).assertJson((json) {
        json.has('tasks').where('tasks', hasLength(1));
      });

      final patched = await client.patch(
        '/api/tasks/00000000000000000001',
        '{"completed":true}',
        headers: {
          ...authHeaders(),
          'content-type': ['application/json'],
        },
      );
      patched.assertStatus(HttpStatus.ok).assertJson((json) {
        json.has('completed').where('completed', isTrue);
      });

      final deleted = await client.delete(
        '/api/tasks/00000000000000000001',
        headers: authHeaders(),
      );
      deleted.assertStatus(HttpStatus.noContent);

      final afterDelete = await client.get(
        '/api/tasks',
        headers: authHeaders(),
      );
      afterDelete.assertStatus(HttpStatus.ok).assertJson((json) {
        json.has('tasks').where('tasks', hasLength(0));
      });
    });

    test('creating a task without a title is rejected', () async {
      final response = await client.post(
        '/api/tasks',
        '{"title":"  "}',
        headers: {
          ...authHeaders(),
          'content-type': ['application/json'],
        },
      );
      // Whitespace-only titles are rejected by the handler's trim check and
      // surfaced as a Routed ValidationError (422).
      response.assertStatus(HttpStatus.unprocessableEntity);
    });

    test('a malformed task id does not match the route', () async {
      final response = await client.patch(
        '/api/tasks/not-an-object-id',
        '{"completed":true}',
        headers: {
          ...authHeaders(),
          'content-type': ['application/json'],
        },
      );
      response.assertStatus(HttpStatus.notFound);
    });

    test(
      'handlers resolve the mocked verifier and store from the container',
      () async {
        final verifier = MockSessionVerifier();
        when(() => verifier.verify('good-jwt'))
            .thenAnswer((_) async => testUser);
        final store = MockTaskStore();
        when(() => store.listTasks('u1')).thenAnswer(
          (_) async => [
            const Task(
              id: '00000000000000000001',
              title: 'mocked',
              userId: 'u1',
            ),
          ],
        );

        final engine = createEngine(
          providers: [
            SessionVerifierServiceProvider(verifier),
            TaskStoreServiceProvider(store),
          ],
        );
        final mockClient = TestClient(RoutedRequestHandler(engine));
        addTearDown(mockClient.close);

        final response = await mockClient.get(
          '/api/tasks',
          headers: authHeaders(),
        );
        response.assertStatus(HttpStatus.ok).assertJson((json) {
          json.has('tasks').where('tasks', hasLength(1));
        });
        verify(() => verifier.verify('good-jwt')).called(1);
        verify(() => store.listTasks('u1')).called(1);
      },
    );

    test('updating a missing task is a 404', () async {
      final response = await client.patch(
        '/api/tasks/00000000000000000099',
        '{"completed":true}',
        headers: {
          ...authHeaders(),
          'content-type': ['application/json'],
        },
      );
      response.assertStatus(HttpStatus.notFound).assertJson((json) {
        json.has('error').where('error', 'task not found');
      });
    });
  });
}
