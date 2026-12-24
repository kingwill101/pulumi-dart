// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_pair_filter.dart';

/// {@template pulumi_ec2_get_key_pair_get_key_pair_args_doc}
/// Arguments for getKeyPair.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_key_pair_get_key_pair_args_doc}
class const GetKeyPairArgs({
  /// Custom filter block as described below.
  final pulumi.Input<List<GetKeyPairFilter>?>? filters,

  /// Whether to include the public key material in the response.
  final pulumi.Input<bool?>? includePublicKey,

  /// Key Pair name.
  final pulumi.Input<String?>? keyName,

  /// Key Pair ID.
  final pulumi.Input<String?>? keyPairId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Any tags assigned to the Key Pair.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetKeyPairFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<GetKeyPairFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'includePublicKey': ?includePublicKey,
      'keyName': ?keyName,
      'keyPairId': ?keyPairId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetKeyPairFilter.fromMap),
      ),
      includePublicKey: pulumi.decodeOptionalInput(
        map['includePublicKey'],
        pulumi.decodeBool,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyPairId: pulumi.decodeOptionalInput(
        map['keyPairId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
