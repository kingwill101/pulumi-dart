// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceAccount represents a GCP service account.
class const GoogleCloudBeyondcorpAppconnectorsV1alphaAppConnectorPrincipalInfoServiceAccountResponse({
  /// Email address of the service account.
  required final pulumi.Input<String> email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(email: pulumi.decodeInput(map['email'], pulumi.decodeString));
  }
}
