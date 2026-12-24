// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_integration_anthropic_anthropic_admin_api_key.dart';
import 'zero_trust_casb_integration_anthropic_anthropic_compliance_api_key.dart';
import 'zero_trust_casb_integration_anthropic_anthropic_workspace_api_key.dart';

class const ZeroTrustCasbIntegrationAnthropic({
  /// Authenticate with an Anthropic Admin API key.
  final pulumi.Input<ZeroTrustCasbIntegrationAnthropicAnthropicAdminApiKey?>?
  anthropicAdminApiKey,

  /// Authenticate with an Anthropic Compliance API key.
  final pulumi.Input<
    ZeroTrustCasbIntegrationAnthropicAnthropicComplianceApiKey?
  >?
  anthropicComplianceApiKey,

  /// Authenticate with an Anthropic Workspace API key.
  final pulumi.Input<
    ZeroTrustCasbIntegrationAnthropicAnthropicWorkspaceApiKey?
  >?
  anthropicWorkspaceApiKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthropicAdminApiKey':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationAnthropicAnthropicAdminApiKey,
            Map<String, dynamic>
          >(anthropicAdminApiKey, (value) => value.toMap()),
      'anthropicComplianceApiKey':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationAnthropicAnthropicComplianceApiKey,
            Map<String, dynamic>
          >(anthropicComplianceApiKey, (value) => value.toMap()),
      'anthropicWorkspaceApiKey':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationAnthropicAnthropicWorkspaceApiKey,
            Map<String, dynamic>
          >(anthropicWorkspaceApiKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthropicAdminApiKey: pulumi.decodeOptionalObjectInput(
        map['anthropicAdminApiKey'],
        ZeroTrustCasbIntegrationAnthropicAnthropicAdminApiKey.fromMap,
      ),
      anthropicComplianceApiKey: pulumi.decodeOptionalObjectInput(
        map['anthropicComplianceApiKey'],
        ZeroTrustCasbIntegrationAnthropicAnthropicComplianceApiKey.fromMap,
      ),
      anthropicWorkspaceApiKey: pulumi.decodeOptionalObjectInput(
        map['anthropicWorkspaceApiKey'],
        ZeroTrustCasbIntegrationAnthropicAnthropicWorkspaceApiKey.fromMap,
      ),
    );
  }
}
