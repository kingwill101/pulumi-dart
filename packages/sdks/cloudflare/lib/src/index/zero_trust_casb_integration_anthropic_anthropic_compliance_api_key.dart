// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbIntegrationAnthropicAnthropicComplianceApiKey({
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Anthropic Compliance API key. This value is write-only and is never persisted to Terraform state.
  required final pulumi.Input<String> complianceApiKey,

  /// Organization ID. Auto-extracted from the key if not provided.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceApiKey': complianceApiKey,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceApiKey: pulumi.decodeInput(
        map['complianceApiKey'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
