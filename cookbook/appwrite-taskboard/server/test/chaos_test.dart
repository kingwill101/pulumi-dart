import 'dart:convert';
import 'dart:math';

import 'package:property_testing/property_testing.dart';
import 'package:routed_testing/routed_testing.dart';
import 'package:server_testing/server_testing.dart';

import 'support/fakes.dart';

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

bool _roundTrippable(String s) {
  try {
    return utf8.decode(utf8.encode(s)) == s;
  } catch (_) {
    return false;
  }
}

void main() {
  group('chaos', () {
    late TestClient client;

    setUpAll(() async {
      client = TestClient(RoutedRequestHandler(testEngine()));
    });

    tearDownAll(() async {
      await client.close();
    });

    test('chaotic titles never produce a 5xx', () async {
      await _check(
        Chaos.string(maxLength: 60).where(
          (s) =>
              s.trim().isNotEmpty && !s.contains('\x00') && _roundTrippable(s),
        ),
        (title) async {
          final response = await client.post(
            '/api/tasks',
            jsonEncode({'title': title}),
            headers: {
              ...authHeaders(),
              'content-type': ['application/json'],
            },
          );
          expect(response.statusCode, isIn([201, 422]));
          if (response.statusCode == 201) {
            final body = jsonDecode(response.body) as Map<String, dynamic>;
            expect(body['title'], title.trim());
          }
        },
      );
    });

    test('chaotic ids never produce a 5xx', () async {
      await _check(
        Chaos.string(maxLength: 30).where(
          (s) =>
              s.isNotEmpty &&
              !s.contains('/') &&
              !RegExp(r'^[0-9a-f]{20}$').hasMatch(s) &&
              _roundTrippable(s),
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
        },
      );
    });

    test('store failures surface as 500 and heal cleanly', () async {
      final store = ChaosTaskStore(
        FakeTaskStore(),
        failureRate: 0.35,
        random: Random(7),
      );
      final chaosClient = TestClient(
        RoutedRequestHandler(testEngine(store: store)),
      );
      addTearDown(chaosClient.close);

      var successes = 0;
      await _check(
        Gen.string(minLength: 1, maxLength: 30).where(
          (s) =>
              s.trim().isNotEmpty &&
              s.codeUnits.every((c) => c >= 32 && c < 127),
        ),
        (title) async {
          final response = await chaosClient.post(
            '/api/tasks',
            jsonEncode({'title': title}),
            headers: {
              ...authHeaders(),
              'content-type': ['application/json'],
            },
          );
          if (response.statusCode == 201) {
            successes++;
          } else {
            expect(response.statusCode, 500);
          }
        },
      );

      // Heal the store: state reflects exactly the successful creates.
      store.failureRate = 0;
      final listed = await chaosClient.get(
        '/api/tasks',
        headers: authHeaders(),
      );
      listed.assertStatus(200);
      final tasks =
          (jsonDecode(listed.body) as Map<String, dynamic>)['tasks']
              as List<dynamic>;
      expect(tasks, hasLength(successes));
    });
  });
}
