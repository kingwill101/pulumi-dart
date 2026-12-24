// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Account used as a credential.
class const ServiceAccountResponseDeploymentmanagerV2beta({
  /// The IAM service account email address like test@myproject.iam.gserviceaccount.com
  required final pulumi.Input<String> email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(email: pulumi.decodeInput(map['email'], pulumi.decodeString));
  }
}
