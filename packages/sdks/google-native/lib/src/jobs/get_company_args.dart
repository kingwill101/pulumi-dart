// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_jobs_v3_get_company_args_doc}
/// Arguments for getCompany.
/// {@endtemplate}
/// {@macro pulumi_jobs_v3_get_company_args_doc}
class const GetCompanyArgs({
  required final pulumi.Input<String> companyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'companyId': companyId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      companyId: pulumi.decodeInput(map['companyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
