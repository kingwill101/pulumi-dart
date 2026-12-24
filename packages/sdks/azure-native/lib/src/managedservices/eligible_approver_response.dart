// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the Azure Active Directory principal that can approve any just-in-time access requests by the principal defined in the EligibleAuthorization.
class const EligibleApproverResponse({
  /// The identifier of the Azure Active Directory principal.
  required final pulumi.Input<String> principalId,

  /// The display name of the Azure Active Directory principal.
  final pulumi.Input<String?>? principalIdDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'principalIdDisplayName': ?principalIdDisplayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalIdDisplayName: pulumi.decodeOptionalInput(
        map['principalIdDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
