// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_data.dart';
import 'workforce_pool_key_use.dart';

/// {@template pulumi_iam_v1_workforce_pool_key_args_doc}
/// The set of arguments for WorkforcePoolKey.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_workforce_pool_key_args_doc}
class const WorkforcePoolKeyArgs({
  /// Immutable. Public half of the asymmetric key.
  final pulumi.Input<KeyData?>? keyData,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> providerId,

  /// The purpose of the key.
  required final pulumi.Input<WorkforcePoolKeyUse> use,
  required final pulumi.Input<String> workforcePoolId,

  /// Required. The ID to use for the key, which becomes the final component of the resource name. This value must be 4-32 characters, and may contain the characters [a-z0-9-].
  required final pulumi.Input<String> workforcePoolProviderKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyData':
          ?pulumi.Input.mapOptionalInputValue<KeyData, Map<String, dynamic>>(
            keyData,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'providerId': providerId,
      'use': pulumi.Input.mapInputValue<WorkforcePoolKeyUse, String>(
        use,
        (value) => value.wireValue,
      ),
      'workforcePoolId': workforcePoolId,
      'workforcePoolProviderKeyId': workforcePoolProviderKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyData: pulumi.decodeOptionalObjectInput(
        map['keyData'],
        KeyData.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      use: pulumi.decodeEnumInput(map['use'], WorkforcePoolKeyUse.fromValue),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
      workforcePoolProviderKeyId: pulumi.decodeInput(
        map['workforcePoolProviderKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
