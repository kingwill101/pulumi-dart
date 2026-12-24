// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_agent_platform_custom_model_get_agent_platform_custom_model_args_doc}
/// Arguments for getAgentPlatformCustomModel.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_custom_model_get_agent_platform_custom_model_args_doc}
class const GetAgentPlatformCustomModelArgs({
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uuid': uuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString));
  }
}
