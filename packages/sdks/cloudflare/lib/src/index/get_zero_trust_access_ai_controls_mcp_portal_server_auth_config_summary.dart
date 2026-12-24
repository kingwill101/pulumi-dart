// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_portal_server_auth_config_summary_config.dart';
import 'get_zero_trust_access_ai_controls_mcp_portal_server_auth_config_summary_registration_info.dart';

class const GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummary({
  /// Available values: "dcr", "manual".
  required final pulumi.Input<String> authMode,
  required final pulumi.Input<double> clientSecretVersion,
  required final pulumi.Input<
    GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummaryConfig
  >
  config,
  required final pulumi.Input<bool> hasClientSecret,
  required final pulumi.Input<
    GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummaryRegistrationInfo
  >
  registrationInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'clientSecretVersion': clientSecretVersion,
      'config':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummaryConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'hasClientSecret': hasClientSecret,
      'registrationInfo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummaryRegistrationInfo,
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
        GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummaryConfig
            .fromMap,
      ),
      hasClientSecret: pulumi.decodeInput(
        map['hasClientSecret'],
        pulumi.decodeBool,
      ),
      registrationInfo: pulumi.decodeObjectInput(
        map['registrationInfo'],
        GetZeroTrustAccessAiControlsMcpPortalServerAuthConfigSummaryRegistrationInfo
            .fromMap,
      ),
    );
  }
}
