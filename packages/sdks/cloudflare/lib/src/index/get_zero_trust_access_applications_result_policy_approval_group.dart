// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyApprovalGroup({
  /// The number of approvals needed to obtain access.
  required final pulumi.Input<double> approvalsNeeded,

  /// A list of emails that can approve the access request.
  required final pulumi.Input<List<String>> emailAddresses,

  /// The UUID of an re-usable email list.
  required final pulumi.Input<String> emailListUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalsNeeded': approvalsNeeded,
      'emailAddresses': emailAddresses,
      'emailListUuid': emailListUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalsNeeded: pulumi.decodeInput(
        map['approvalsNeeded'],
        pulumi.decodeNumber,
      ),
      emailAddresses: pulumi.decodeInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailListUuid: pulumi.decodeInput(
        map['emailListUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
