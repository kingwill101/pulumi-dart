// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefinitionEligibleAuthorizationJustInTimeAccessPolicyApprover({
  /// The display name of the Azure Active Directory Principal for the approver.
  final pulumi.Input<String?>? principalDisplayName,

  /// The Principal ID of the Azure Active Directory principal for the approver.
  required final pulumi.Input<String> principalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalDisplayName': ?principalDisplayName,
      'principalId': principalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalDisplayName: pulumi.decodeOptionalInput(
        map['principalDisplayName'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
    );
  }
}
