// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbIntegrationGoogleWorkspaceGoogleDomainWideDelegationServiceAccount({
  /// A Google Workspace super administrator email address.
  required final pulumi.Input<String> administratorEmail,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Contents of a Google service account JSON key file. This value is write-only and is never persisted to Terraform state.
  required final pulumi.Input<String> serviceAccountKeyJson,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorEmail': administratorEmail,
      'serviceAccountKeyJson': serviceAccountKeyJson,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorEmail: pulumi.decodeInput(
        map['administratorEmail'],
        pulumi.decodeString,
      ),
      serviceAccountKeyJson: pulumi.decodeInput(
        map['serviceAccountKeyJson'],
        pulumi.decodeString,
      ),
    );
  }
}
