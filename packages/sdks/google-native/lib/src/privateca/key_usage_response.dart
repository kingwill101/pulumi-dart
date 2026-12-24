// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_key_usage_options_response.dart';
import 'key_usage_options_response.dart';
import 'object_id_response.dart';

/// A KeyUsage describes key usage values that may appear in an X.509 certificate.
class const KeyUsageResponse({
  /// Describes high-level ways in which a key may be used.
  required final pulumi.Input<KeyUsageOptionsResponse> baseKeyUsage,

  /// Detailed scenarios in which a key may be used.
  required final pulumi.Input<ExtendedKeyUsageOptionsResponse> extendedKeyUsage,

  /// Used to describe extended key usages that are not listed in the KeyUsage.ExtendedKeyUsageOptions message.
  required final pulumi.Input<List<ObjectIdResponse>> unknownExtendedKeyUsages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseKeyUsage':
          pulumi.Input.mapInputValue<
            KeyUsageOptionsResponse,
            Map<String, dynamic>
          >(baseKeyUsage, (value) => value.toMap()),
      'extendedKeyUsage':
          pulumi.Input.mapInputValue<
            ExtendedKeyUsageOptionsResponse,
            Map<String, dynamic>
          >(extendedKeyUsage, (value) => value.toMap()),
      'unknownExtendedKeyUsages':
          pulumi.Input.mapInputValue<
            List<ObjectIdResponse>,
            List<Map<String, dynamic>>
          >(
            unknownExtendedKeyUsages,
            (value) =>
                pulumi.Input.encodeList<ObjectIdResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseKeyUsage: pulumi.decodeObjectInput(
        map['baseKeyUsage'],
        KeyUsageOptionsResponse.fromMap,
      ),
      extendedKeyUsage: pulumi.decodeObjectInput(
        map['extendedKeyUsage'],
        ExtendedKeyUsageOptionsResponse.fromMap,
      ),
      unknownExtendedKeyUsages: pulumi.decodeInput(
        map['unknownExtendedKeyUsages'],
        (value) => pulumi.decodeObjectList(value, ObjectIdResponse.fromMap),
      ),
    );
  }
}
