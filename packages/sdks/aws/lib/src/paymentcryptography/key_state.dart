// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_key_attribute.dart';
import 'key_timeouts.dart';

/// Input properties used for looking up and filtering Key resources.
class const KeyState({
  /// ARN of the key.
  final pulumi.Input<String?>? arn,

  /// Number of days between 3 and 180 to wait after the resource is deleted before the key is deleted.
  final pulumi.Input<int?>? deletionWindowInDays,

  /// Whether to enable the key.
  final pulumi.Input<bool?>? enabled,

  /// Whether the key is exportable from the service.
  final pulumi.Input<bool?>? exportable,

  /// Role of the key, the algorithm it supports, and the cryptographic operations allowed with the key.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<KeyKeyAttribute>?>? keyAttributes,

  /// Key check value (KCV) is used to check if all parties holding a given key have the same key or to detect that a key has changed.
  final pulumi.Input<String?>? keyCheckValue,

  /// Algorithm that AWS Payment Cryptography uses to calculate the key check value (KCV).
  final pulumi.Input<String?>? keyCheckValueAlgorithm,

  /// Source of the key material.
  final pulumi.Input<String?>? keyOrigin,

  /// State of key that is being created or deleted.
  final pulumi.Input<String?>? keyState,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the key. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<KeyTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deletionWindowInDays': ?deletionWindowInDays,
      'enabled': ?enabled,
      'exportable': ?exportable,
      'keyAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeyKeyAttribute>,
            List<Map<String, dynamic>>
          >(
            keyAttributes,
            (value) =>
                pulumi.Input.encodeList<KeyKeyAttribute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'keyCheckValue': ?keyCheckValue,
      'keyCheckValueAlgorithm': ?keyCheckValueAlgorithm,
      'keyOrigin': ?keyOrigin,
      'keyState': ?keyState,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            KeyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deletionWindowInDays: pulumi.decodeOptionalInput(
        map['deletionWindowInDays'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exportable: pulumi.decodeOptionalInput(
        map['exportable'],
        pulumi.decodeBool,
      ),
      keyAttributes: pulumi.decodeOptionalInput(
        map['keyAttributes'],
        (value) => pulumi.decodeObjectList(value, KeyKeyAttribute.fromMap),
      ),
      keyCheckValue: pulumi.decodeOptionalInput(
        map['keyCheckValue'],
        pulumi.decodeString,
      ),
      keyCheckValueAlgorithm: pulumi.decodeOptionalInput(
        map['keyCheckValueAlgorithm'],
        pulumi.decodeString,
      ),
      keyOrigin: pulumi.decodeOptionalInput(
        map['keyOrigin'],
        pulumi.decodeString,
      ),
      keyState: pulumi.decodeOptionalInput(
        map['keyState'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        KeyTimeouts.fromMap,
      ),
    );
  }
}
