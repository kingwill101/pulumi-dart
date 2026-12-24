// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_key_attribute.dart';
import 'key_timeouts.dart';

/// {@template pulumi_paymentcryptography_key_key_args_doc}
/// The set of arguments for Key.
/// {@endtemplate}
/// {@macro pulumi_paymentcryptography_key_key_args_doc}
class const KeyArgs({
  /// Number of days between 3 and 180 to wait after the resource is deleted before the key is deleted.
  final pulumi.Input<int?>? deletionWindowInDays,

  /// Whether to enable the key.
  final pulumi.Input<bool?>? enabled,

  /// Whether the key is exportable from the service.
  required final pulumi.Input<bool> exportable,

  /// Role of the key, the algorithm it supports, and the cryptographic operations allowed with the key.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<KeyKeyAttribute>?>? keyAttributes,

  /// Algorithm that AWS Payment Cryptography uses to calculate the key check value (KCV).
  final pulumi.Input<String?>? keyCheckValueAlgorithm,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the key. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<KeyTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionWindowInDays': ?deletionWindowInDays,
      'enabled': ?enabled,
      'exportable': exportable,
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
      'keyCheckValueAlgorithm': ?keyCheckValueAlgorithm,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            KeyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionWindowInDays: pulumi.decodeOptionalInput(
        map['deletionWindowInDays'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exportable: pulumi.decodeInput(map['exportable'], pulumi.decodeBool),
      keyAttributes: pulumi.decodeOptionalInput(
        map['keyAttributes'],
        (value) => pulumi.decodeObjectList(value, KeyKeyAttribute.fromMap),
      ),
      keyCheckValueAlgorithm: pulumi.decodeOptionalInput(
        map['keyCheckValueAlgorithm'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        KeyTimeouts.fromMap,
      ),
    );
  }
}
