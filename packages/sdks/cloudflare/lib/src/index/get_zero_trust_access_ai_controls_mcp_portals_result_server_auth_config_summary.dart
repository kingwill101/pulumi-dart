// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_portals_result_server_auth_config_summary_config.dart';
import 'get_zero_trust_access_ai_controls_mcp_portals_result_server_auth_config_summary_registration_info.dart';

class const GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummary({
  /// Available values: "dcr", "manual".
  required final pulumi.Input<String> authMode,
  required final pulumi.Input<double> clientSecretVersion,
  required final pulumi.Input<
    GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryConfig
  >
  config,
  required final pulumi.Input<bool> hasClientSecret,
  required final pulumi.Input<
    GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryRegistrationInfo
  >
  registrationInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'clientSecretVersion': clientSecretVersion,
      'config':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'hasClientSecret': hasClientSecret,
      'registrationInfo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryRegistrationInfo,
            Map<String, dynamic>
          >(registrationInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], pulumi.decodeString),
      clientSecretVersion: pulumi.decodeInput(
        map['clientSecretVersion'],
        pulumi.decodeNumber,
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryConfig
            .fromMap,
      ),
      hasClientSecret: pulumi.decodeInput(
        map['hasClientSecret'],
        pulumi.decodeBool,
      ),
      registrationInfo: pulumi.decodeObjectInput(
        map['registrationInfo'],
        GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryRegistrationInfo
            .fromMap,
      ),
    );
  }
}
