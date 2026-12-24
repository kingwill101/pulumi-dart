// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudsupport_v2_get_case_args_doc}
/// Arguments for getCase.
/// {@endtemplate}
/// {@macro pulumi_cloudsupport_v2_get_case_args_doc}
class const GetCaseArgs({
  required final pulumi.Input<String> caseId,
  required final pulumi.Input<String> v2Id,
  required final pulumi.Input<String> v2Id1,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caseId': caseId, 'v2Id': v2Id, 'v2Id1': v2Id1};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseId: pulumi.decodeInput(map['caseId'], pulumi.decodeString),
      v2Id: pulumi.decodeInput(map['v2Id'], pulumi.decodeString),
      v2Id1: pulumi.decodeInput(map['v2Id1'], pulumi.decodeString),
    );
  }
}
