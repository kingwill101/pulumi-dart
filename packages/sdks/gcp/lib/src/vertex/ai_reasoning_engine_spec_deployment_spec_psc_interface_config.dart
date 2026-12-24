// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_spec_deployment_spec_psc_interface_config_dns_peering_config.dart';

class const AiReasoningEngineSpecDeploymentSpecPscInterfaceConfig({
  /// Optional. DNS peering configurations.
  /// When specified, Vertex AI will attempt to configure DNS
  /// peering zones in the tenant project VPC to resolve the
  /// specified domains using the target network's Cloud DNS.
  /// The user must grant the dns.peer role to the Vertex AI
  /// service Agent on the target project.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiReasoningEngineSpecDeploymentSpecPscInterfaceConfigDnsPeeringConfig>?
  >?
  dnsPeeringConfigs,

  /// Optional. The name of the Compute Engine network attachment
  /// to attach to the resource within the region and user project.
  /// To specify this field, you must have already created a network attachment.
  /// This field is only used for resources using PSC-Interface.
  final pulumi.Input<String?>? networkAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsPeeringConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineSpecDeploymentSpecPscInterfaceConfigDnsPeeringConfig
            >,
            List<Map<String, dynamic>>
          >(
            dnsPeeringConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineSpecDeploymentSpecPscInterfaceConfigDnsPeeringConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkAttachment': ?networkAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsPeeringConfigs: pulumi.decodeOptionalInput(
        map['dnsPeeringConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineSpecDeploymentSpecPscInterfaceConfigDnsPeeringConfig
              .fromMap,
        ),
      ),
      networkAttachment: pulumi.decodeOptionalInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
