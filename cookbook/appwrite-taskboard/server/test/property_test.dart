import 'dart:convert';

import 'package:appwrite_taskboard_server/app.dart';
import 'package:property_testing/property_testing.dart';
import 'package:routed_testing/routed_testing.dart';
import 'package:server_testing/server_testing.dart';

import 'support/fakes.dart';

/// Printable-ASCII strings (safe to put in headers/bodies), excluding the
/// one token the fake verifier accepts.
final _tokenGen = Gen.string(
  minLength: 1,
  maxLength: 24,
).where((s) => s != 'good-jwt' && s.codeUnits.every((c) => c >= 32 && c < 127));

Generator<String> _titleGen() => Gen.string(minLength: 1, maxLength: 40).where(
  (s) => s.trim().isNotEmpty && s.codeUnits.every((c) => c >= 32 && c < 127),
);

Future<void> _check<T>(
  Generator<T> gen,
  Future<void> Function(T) property,
) async {
  final result = await PropertyTestRunner<T>(
    gen,
    property,
    PropertyConfig(numTests: 60, seed: 42),
  ).run();
  expect(result.success, isTrue, reason: result.report);
}

void main() {
  group('taskboard server properties', () {
    late TestClient client;

    setUpAll(() async {
      client = TestClient(RoutedRequestHandler(testEngine()));
    });

    tearDownAll(() async {
      await client.close();
    });

    test('any token other than the valid one is unauthorized', () async {
      await _check(_tokenGen, (token) async {
        final me = await client.get('/api/me', headers: authHeaders(token));
        me.assertStatus(401);
        final tasks = await client.get(
          '/api/tasks',
          headers: authHeaders(token),
        );
        tasks.assertStatus(401);
      });
    });

    test('created titles round-trip through list', () async {
      await _check(_titleGen(), (title) async {
        final created = await client.post(
          '/api/tasks',
          jsonEncode({'title': title}),
          headers: {
            ...authHeaders(),
            'content-type': ['application/json'],
          },
        );
        created.assertStatus(201);
        final body = jsonDecode(created.body) as Map<String, dynamic>;
        expect(body['title'], title.trim());
        expect(body['userId'], 'u1');
        expect(body['completed'], isFalse);

        final listed = await client.get('/api/tasks', headers: authHeaders());
        listed.assertStatus(200);
        final tasks =
            (jsonDecode(listed.body) as Map<String, dynamic>)['tasks']
                as List<dynamic>;
        expect(tasks.any((t) => (t as Map)['\$id'] == body['\$id']), isTrue);
      });
    });

    test('whitespace-only titles are always rejected', () async {
      await _check(Gen.integer(min: 0, max: 6).map((n) => ' ' * n), (
        title,
      ) async {
        final response = await client.post(
          '/api/tasks',
          jsonEncode({'title': title}),
          headers: {
            ...authHeaders(),
            'content-type': ['application/json'],
          },
        );
        response.assertStatus(422);
      });
    });

    test('completed toggles to any generated boolean', () async {
      await _check(Gen.boolean(), (completed) async {
        final created = await client.post(
          '/api/tasks',
          jsonEncode({'title': 'toggle probe'}),
          headers: {
            ...authHeaders(),
            'content-type': ['application/json'],
          },
        );
        final id =
            (jsonDecode(created.body) as Map<String, dynamic>)['\$id']
                as String;
        final patched = await client.patch(
          '/api/tasks/$id',
          jsonEncode({'completed': completed}),
          headers: {
            ...authHeaders(),
            'content-type': ['application/json'],
          },
        );
        patched.assertStatus(200);
        expect(
          (jsonDecode(patched.body) as Map<String, dynamic>)['completed'],
          completed,
        );
      });
    });

    test('non-boolean completed values are always rejected', () async {
      await _check(
        Gen.oneOfGen<dynamic>([
          Gen.integer(),
          Gen.double_(),
          Gen.string(maxLength: 8),
        ]),
        (value) async {
          final response = await client.patch(
            '/api/tasks/00000000000000000001',
            jsonEncode({'completed': value}),
            headers: {
              ...authHeaders(),
              'content-type': ['application/json'],
            },
          );
          response.assertStatus(422);
        },
      );
    });

    test('allowed CORS origins pass preflight, others do not', () async {
      await _check(Gen.oneOf(defaultCorsOrigins), (origin) async {
        final response = await client.options(
          '/api/tasks',
          headers: {
            'Origin': [origin],
            'Access-Control-Request-Method': ['POST'],
            'Access-Control-Request-Headers': ['authorization'],
          },
        );
        response.assertStatus(204);
        response.assertHeader('access-control-allow-origin', origin);
      });

      await _check(
        Gen.integer(
          min: 0,
          max: 100000,
        ).map((n) => 'https://evil-$n.example.com'),
        (origin) async {
          final response = await client.options(
            '/api/tasks',
            headers: {
              'Origin': [origin],
              'Access-Control-Request-Method': ['POST'],
              'Access-Control-Request-Headers': ['authorization'],
            },
          );
          response.assertStatus(403);
        },
      );
    });

    test('objectId route param matches only 20-hex ids', () async {
      // Valid format, missing task: reaches the handler (404 JSON body).
      await _check(
        Gen.integer(
          min: 0,
          max: 999999999,
        ).map((n) => (1000000000 + n).toString().padLeft(20, '0')),
        (id) async {
          final response = await client.patch(
            '/api/tasks/$id',
            jsonEncode({'completed': true}),
            headers: {
              ...authHeaders(),
              'content-type': ['application/json'],
            },
          );
          response.assertStatus(404);
          expect(response.body, contains('task not found'));
        },
      );

      // Anything else: no route match (404 without the handler body).
      await _check(
        Gen.string(minLength: 1, maxLength: 24).where(
          (s) =>
              !s.contains('/') &&
              s.codeUnits.every((c) => c >= 32 && c < 127) &&
              !RegExp(r'^[0-9a-f]{20}$').hasMatch(s),
        ),
        (id) async {
          final response = await client.patch(
            '/api/tasks/$id',
            jsonEncode({'completed': true}),
            headers: {
              ...authHeaders(),
              'content-type': ['application/json'],
            },
          );
          response.assertStatus(404);
          expect(response.body, isNot(contains('task not found')));
        },
      );
    });
  });
}
