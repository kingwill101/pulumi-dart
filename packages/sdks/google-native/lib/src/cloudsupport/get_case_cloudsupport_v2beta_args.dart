// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudsupport_v2beta_get_case_cloudsupport_v2beta_args_doc}
/// Arguments for getCase.
/// {@endtemplate}
/// {@macro pulumi_cloudsupport_v2beta_get_case_cloudsupport_v2beta_args_doc}
class const GetCaseCloudsupportV2betaArgs({
  required final pulumi.Input<String> caseId,
  required final pulumi.Input<String> v2betaId1,
  required final pulumi.Input<String> v2betumId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseId': caseId,
      'v2betaId1': v2betaId1,
      'v2betumId': v2betumId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseId: pulumi.decodeInput(map['caseId'], pulumi.decodeString),
      v2betaId1: pulumi.decodeInput(map['v2betaId1'], pulumi.decodeString),
      v2betumId: pulumi.decodeInput(map['v2betumId'], pulumi.decodeString),
    );
  }
}
