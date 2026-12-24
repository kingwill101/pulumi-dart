// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagetransfer_v1_get_agent_pool_args_doc}
/// Arguments for getAgentPool.
/// {@endtemplate}
/// {@macro pulumi_storagetransfer_v1_get_agent_pool_args_doc}
class const GetAgentPoolArgs({
  required final pulumi.Input<String> agentPoolId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agentPoolId': agentPoolId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolId: pulumi.decodeInput(map['agentPoolId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
