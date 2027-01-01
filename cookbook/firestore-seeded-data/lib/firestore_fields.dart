import 'dart:convert' as convert;
import 'dart:typed_data';

/// A Firestore document path stored with the REST API's referenceValue type.
final class FirestoreReference {
  const FirestoreReference(this.path);

  final String path;
}

/// A latitude and longitude stored with Firestore's geoPointValue type.
final class FirestoreGeoPoint {
  const FirestoreGeoPoint({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;
}

/// Encodes ordinary Dart values as Firestore document fields JSON.
///
/// The Pulumi GCP provider's `firestore.Document` resource accepts the same
/// type-discriminated JSON string used by the Google Firestore REST API.
final class FirestoreFields {
  const FirestoreFields._();

  static String encode(Map<String, Object?> data) {
    final encoded = <String, Object?>{
      for (final entry in data.entries) entry.key: _encodeValue(entry.value),
    };
    return convert.jsonEncode(encoded);
  }

  static Object? _encodeValue(Object? value) {
    if (value == null) return {'nullValue': null};
    if (value is bool) return {'booleanValue': value};
    if (value is int) return {'integerValue': value.toString()};
    if (value is double) return {'doubleValue': value};
    if (value is String) return {'stringValue': value};
    if (value is DateTime) {
      return {'timestampValue': value.toUtc().toIso8601String()};
    }
    if (value is Uint8List) {
      return {'bytesValue': convert.base64.encode(value)};
    }
    if (value is FirestoreReference) {
      return {'referenceValue': value.path};
    }
    if (value is FirestoreGeoPoint) {
      return {
        'geoPointValue': {
          'latitude': value.latitude,
          'longitude': value.longitude,
        },
      };
    }
    if (value is List) {
      return {
        'arrayValue': {
          'values': [for (final item in value) _encodeValue(item)],
        },
      };
    }
    if (value is Map<String, Object?>) {
      return {
        'mapValue': {
          'fields': {
            for (final entry in value.entries)
              entry.key: _encodeValue(entry.value),
          },
        },
      };
    }
    throw ArgumentError.value(
      value,
      'FirestoreFields.encode',
      'Unsupported Firestore value type: ${value.runtimeType}.',
    );
  }
}
