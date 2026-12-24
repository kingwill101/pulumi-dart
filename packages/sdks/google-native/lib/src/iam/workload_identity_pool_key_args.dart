// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_data.dart';
import 'workload_identity_pool_key_use.dart';

/// {@template pulumi_iam_v1_workload_identity_pool_key_args_doc}
/// The set of arguments for WorkloadIdentityPoolKey.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_workload_identity_pool_key_args_doc}
class const WorkloadIdentityPoolKeyArgs({
  /// Immutable. Public half of the asymmetric key.
  final pulumi.Input<KeyData?>? keyData,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> providerId,

  /// The purpose of the key.
  required final pulumi.Input<WorkloadIdentityPoolKeyUse> use,
  required final pulumi.Input<String> workloadIdentityPoolId,

  /// Required. The ID to use for the key, which becomes the final component of the resource name. This value should be 4-32 characters, and may contain the characters [a-z0-9-].
  required final pulumi.Input<String> workloadIdentityPoolProviderKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyData':
          ?pulumi.Input.mapOptionalInputValue<KeyData, Map<String, dynamic>>(
            keyData,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'project': ?project,
      'providerId': providerId,
      'use': pulumi.Input.mapInputValue<WorkloadIdentityPoolKeyUse, String>(
        use,
        (value) => value.wireValue,
      ),
      'workloadIdentityPoolId': workloadIdentityPoolId,
      'workloadIdentityPoolProviderKeyId': workloadIdentityPoolProviderKeyId,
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      use: pulumi.decodeEnumInput(
        map['use'],
        WorkloadIdentityPoolKeyUse.fromValue,
      ),
      workloadIdentityPoolId: pulumi.decodeInput(
        map['workloadIdentityPoolId'],
        pulumi.decodeString,
      ),
      workloadIdentityPoolProviderKeyId: pulumi.decodeInput(
        map['workloadIdentityPoolProviderKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
