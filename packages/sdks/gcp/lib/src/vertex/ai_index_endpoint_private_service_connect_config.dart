// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_index_endpoint_private_service_connect_config_psc_automation_config.dart';

class const AiIndexEndpointPrivateServiceConnectConfig({
  /// If set to true, the IndexEndpoint is created without private service access.
  required final pulumi.Input<bool> enablePrivateServiceConnect,

  /// A list of Projects from which the forwarding rule will target the service attachment.
  final pulumi.Input<List<String>?>? projectAllowlists,

  /// List of projects and networks where the PSC endpoints will be created. This field is used by Online Inference(Prediction) only.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiIndexEndpointPrivateServiceConnectConfigPscAutomationConfig>?
  >?
  pscAutomationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateServiceConnect': enablePrivateServiceConnect,
      'projectAllowlists': ?projectAllowlists,
      'pscAutomationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiIndexEndpointPrivateServiceConnectConfigPscAutomationConfig>,
            List<Map<String, dynamic>>
          >(
            pscAutomationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiIndexEndpointPrivateServiceConnectConfigPscAutomationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateServiceConnect: pulumi.decodeInput(
        map['enablePrivateServiceConnect'],
        pulumi.decodeBool,
      ),
      projectAllowlists: pulumi.decodeOptionalInput(
        map['projectAllowlists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pscAutomationConfigs: pulumi.decodeOptionalInput(
        map['pscAutomationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiIndexEndpointPrivateServiceConnectConfigPscAutomationConfig.fromMap,
        ),
      ),
    );
  }
}
