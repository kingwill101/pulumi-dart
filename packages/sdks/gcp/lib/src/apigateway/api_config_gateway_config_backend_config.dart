// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiConfigGatewayConfigBackendConfig({
  /// Google Cloud IAM service account used to sign OIDC tokens for backends that have authentication configured
  /// (https://cloud.google.com/service-infrastructure/docs/service-management/reference/rest/v1/services.configs#backend).
  required final pulumi.Input<String> googleServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'googleServiceAccount': googleServiceAccount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleServiceAccount: pulumi.decodeInput(
        map['googleServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
