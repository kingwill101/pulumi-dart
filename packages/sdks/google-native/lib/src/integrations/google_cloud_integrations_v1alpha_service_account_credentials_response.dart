// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the service account which can be used to generate access token for authenticating the service call.
class const GoogleCloudIntegrationsV1alphaServiceAccountCredentialsResponse({
  /// A space-delimited list of requested scope permissions.
  required final pulumi.Input<String> scope,

  /// Name of the service account that has the permission to make the request.
  required final pulumi.Input<String> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope, 'serviceAccount': serviceAccount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
