// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_integration_openai_chatgpt_compliance_api_key.dart';
import 'zero_trust_casb_integration_openai_chatgpt_standard_api_key.dart';

class const ZeroTrustCasbIntegrationOpenai({
  /// Authenticate with an OpenAI Compliance API key. Requires an Enterprise plan.
  final pulumi.Input<ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey?>?
  chatgptComplianceApiKey,

  /// Authenticate with an OpenAI Admin API key.
  final pulumi.Input<ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey?>?
  chatgptStandardApiKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatgptComplianceApiKey':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey,
            Map<String, dynamic>
          >(chatgptComplianceApiKey, (value) => value.toMap()),
      'chatgptStandardApiKey':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey,
            Map<String, dynamic>
          >(chatgptStandardApiKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatgptComplianceApiKey: pulumi.decodeOptionalObjectInput(
        map['chatgptComplianceApiKey'],
        ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey.fromMap,
      ),
      chatgptStandardApiKey: pulumi.decodeOptionalObjectInput(
        map['chatgptStandardApiKey'],
        ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey.fromMap,
      ),
    );
  }
}
