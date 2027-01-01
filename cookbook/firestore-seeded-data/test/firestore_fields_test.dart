import 'dart:convert';

import 'package:pulumi_dart_cookbook_firestore_seeded_data/firestore_fields.dart';
import 'package:test/test.dart';

void main() {
  test('encodes primitive, nested, reference, geo, and timestamp values', () {
    final encoded =
        jsonDecode(
              FirestoreFields.encode({
                'enabled': true,
                'count': 42,
                'price': 19.99,
                'updated': DateTime.utc(2026, 5, 22),
                'metadata': {'label': 'こんにちは'},
                'reference': const FirestoreReference(
                  'projects/p/databases/(default)/documents/plans/premium',
                ),
                'office': const FirestoreGeoPoint(
                  latitude: 35.6762,
                  longitude: 139.6503,
                ),
                'regions': ['us', 'jp'],
              }),
            )
            as Map<String, dynamic>;

    expect(encoded['enabled'], {'booleanValue': true});
    expect(encoded['count'], {'integerValue': '42'});
    expect(encoded['price'], {'doubleValue': 19.99});
    expect(encoded['updated'], {'timestampValue': '2026-05-22T00:00:00.000Z'});
    expect(encoded['metadata'], {
      'mapValue': {
        'fields': {
          'label': {'stringValue': 'こんにちは'},
        },
      },
    });
    expect(encoded['reference'], {
      'referenceValue':
          'projects/p/databases/(default)/documents/plans/premium',
    });
    expect(encoded['office'], {
      'geoPointValue': {'latitude': 35.6762, 'longitude': 139.6503},
    });
    expect(encoded['regions'], {
      'arrayValue': {
        'values': [
          {'stringValue': 'us'},
          {'stringValue': 'jp'},
        ],
      },
    });
  });

  test('rejects unsupported values', () {
    expect(
      () => FirestoreFields.encode({'invalid': Object()}),
      throwsA(isA<ArgumentError>()),
    );
  });
}
