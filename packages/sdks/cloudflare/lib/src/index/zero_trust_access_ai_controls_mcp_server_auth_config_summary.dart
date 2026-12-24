// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_ai_controls_mcp_server_auth_config_summary_config.dart';
import 'zero_trust_access_ai_controls_mcp_server_auth_config_summary_registration_info.dart';

class const ZeroTrustAccessAiControlsMcpServerAuthConfigSummary({
  /// Available values: "dcr", "manual".
  final pulumi.Input<String?>? authMode,
  final pulumi.Input<double?>? clientSecretVersion,
  final pulumi.Input<
    ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryConfig?
  >?
  config,
  final pulumi.Input<bool?>? hasClientSecret,
  final pulumi.Input<
    ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryRegistrationInfo?
  >?
  registrationInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': ?authMode,
      'clientSecretVersion': ?clientSecretVersion,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'hasClientSecret': ?hasClientSecret,
      'registrationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryRegistrationInfo,
            Map<String, dynamic>
          >(registrationInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      clientSecretVersion: pulumi.decodeOptionalInput(
        map['clientSecretVersion'],
        pulumi.decodeNumber,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryConfig.fromMap,
      ),
      hasClientSecret: pulumi.decodeOptionalInput(
        map['hasClientSecret'],
        pulumi.decodeBool,
      ),
      registrationInfo: pulumi.decodeOptionalObjectInput(
        map['registrationInfo'],
        ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryRegistrationInfo
            .fromMap,
      ),
    );
  }
}
