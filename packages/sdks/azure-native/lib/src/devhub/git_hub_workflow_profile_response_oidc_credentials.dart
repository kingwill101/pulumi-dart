// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The fields needed for OIDC with GitHub.
class const GitHubWorkflowProfileResponseOidcCredentials({
  /// Azure Application Client ID
  final pulumi.Input<String?>? azureClientId,

  /// Azure Directory (tenant) ID
  final pulumi.Input<String?>? azureTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureClientId': ?azureClientId,
      'azureTenantId': ?azureTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureClientId: pulumi.decodeOptionalInput(
        map['azureClientId'],
        pulumi.decodeString,
      ),
      azureTenantId: pulumi.decodeOptionalInput(
        map['azureTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
