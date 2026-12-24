// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyRequireGsuite({
  /// The email of the Google Workspace group.
  required final pulumi.Input<String> email,

  /// The ID of your Google Workspace identity provider.
  required final pulumi.Input<String> identityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'identityProviderId': identityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      identityProviderId: pulumi.decodeInput(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
