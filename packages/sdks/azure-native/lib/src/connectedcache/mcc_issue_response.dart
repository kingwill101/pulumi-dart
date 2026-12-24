// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mcc cache node resource issue properties.
class const MccIssueResponse({
  /// Mcc cache node issue detail string.
  required final pulumi.Input<String> detailString,

  /// Mcc cache node issue related help link.
  required final pulumi.Input<String> helpLink,

  /// Mcc cache node issue end date.
  required final pulumi.Input<String> issueEndDate,

  /// Mcc cache node issue start date.
  required final pulumi.Input<String> issueStartDate,

  /// Mcc cache node issue type.
  required final pulumi.Input<String> mccIssueType,

  /// Mcc cache node issues toastString.
  required final pulumi.Input<String> toastString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailString': detailString,
      'helpLink': helpLink,
      'issueEndDate': issueEndDate,
      'issueStartDate': issueStartDate,
      'mccIssueType': mccIssueType,
      'toastString': toastString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailString: pulumi.decodeInput(
        map['detailString'],
        pulumi.decodeString,
      ),
      helpLink: pulumi.decodeInput(map['helpLink'], pulumi.decodeString),
      issueEndDate: pulumi.decodeInput(
        map['issueEndDate'],
        pulumi.decodeString,
      ),
      issueStartDate: pulumi.decodeInput(
        map['issueStartDate'],
        pulumi.decodeString,
      ),
      mccIssueType: pulumi.decodeInput(
        map['mccIssueType'],
        pulumi.decodeString,
      ),
      toastString: pulumi.decodeInput(map['toastString'], pulumi.decodeString),
    );
  }
}
