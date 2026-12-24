// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_private_service_connect_config_psc_automation_config.dart';

class const AiEndpointPrivateServiceConnectConfig({
  /// Required. If true, expose the IndexEndpoint via private service connect.
  required final pulumi.Input<bool> enablePrivateServiceConnect,

  /// (Optional, Beta)
  /// If set to true, enable secure private service connect with IAM authorization. Otherwise, private service connect will be done without authorization. Note latency will be slightly increased if authorization is enabled.
  final pulumi.Input<bool?>? enableSecurePrivateServiceConnect,

  /// A list of Projects from which the forwarding rule will target the service attachment.
  final pulumi.Input<List<String>?>? projectAllowlists,

  /// List of projects and networks where the PSC endpoints will be created. This field is used by Online Inference(Prediction) only.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiEndpointPrivateServiceConnectConfigPscAutomationConfig>?
  >?
  pscAutomationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateServiceConnect': enablePrivateServiceConnect,
      'enableSecurePrivateServiceConnect': ?enableSecurePrivateServiceConnect,
      'projectAllowlists': ?projectAllowlists,
      'pscAutomationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEndpointPrivateServiceConnectConfigPscAutomationConfig>,
            List<Map<String, dynamic>>
          >(
            pscAutomationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiEndpointPrivateServiceConnectConfigPscAutomationConfig,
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
      enableSecurePrivateServiceConnect: pulumi.decodeOptionalInput(
        map['enableSecurePrivateServiceConnect'],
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
          AiEndpointPrivateServiceConnectConfigPscAutomationConfig.fromMap,
        ),
      ),
    );
  }
}
