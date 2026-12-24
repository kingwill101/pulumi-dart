// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_policy.dart';

/// {@template pulumi_binaryauthorization_v1_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_binaryauthorization_v1_policy_args_doc}
class const PolicyArgs({
  /// Optional. A description comment about the policy.
  final pulumi.Input<String?>? description,

  /// Optional. GKE platform-specific policy.
  final pulumi.Input<GkePolicy?>? gkePolicy,
  required final pulumi.Input<String> platformId,

  /// Required. The platform policy ID.
  required final pulumi.Input<String> policyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gkePolicy':
          ?pulumi.Input.mapOptionalInputValue<GkePolicy, Map<String, dynamic>>(
            gkePolicy,
            (value) => value.toMap(),
          ),
      'platformId': platformId,
      'policyId': policyId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gkePolicy: pulumi.decodeOptionalObjectInput(
        map['gkePolicy'],
        GkePolicy.fromMap,
      ),
      platformId: pulumi.decodeInput(map['platformId'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
