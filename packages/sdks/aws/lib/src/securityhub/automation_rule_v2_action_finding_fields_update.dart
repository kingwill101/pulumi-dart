// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleV2ActionFindingFieldsUpdate({
  /// A comment for the finding.
  final pulumi.Input<String?>? comment,

  /// The severity ID to assign.
  final pulumi.Input<int?>? severityId,

  /// The status ID to assign.
  final pulumi.Input<int?>? statusId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'severityId': ?severityId,
      'statusId': ?statusId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      severityId: pulumi.decodeOptionalInput(
        map['severityId'],
        pulumi.decodeInt,
      ),
      statusId: pulumi.decodeOptionalInput(map['statusId'], pulumi.decodeInt),
    );
  }
}
