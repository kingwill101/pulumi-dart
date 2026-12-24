// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey({
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// OpenAI Admin API key with api.management.read access. This value is write-only and is never persisted to Terraform state.
  required final pulumi.Input<String> adminApiKey,

  /// OpenAI Organization ID.
  required final pulumi.Input<String> organizationId,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// OpenAI Project API key, used for DLP. This value is write-only and is never persisted to Terraform state.
  final pulumi.Input<String?>? projectApiKey,

  /// OpenAI Project ID, used for DLP.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminApiKey': adminApiKey,
      'organizationId': organizationId,
      'projectApiKey': ?projectApiKey,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminApiKey: pulumi.decodeInput(map['adminApiKey'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      projectApiKey: pulumi.decodeOptionalInput(
        map['projectApiKey'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
