// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_get_evidence_args_doc}
/// Arguments for getEvidence.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_get_evidence_args_doc}
class const GetEvidenceArgs({
  /// The evidence name.
  required final pulumi.Input<String> evidenceName,

  /// Report Name.
  required final pulumi.Input<String> reportName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evidenceName': evidenceName,
      'reportName': reportName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evidenceName: pulumi.decodeInput(
        map['evidenceName'],
        pulumi.decodeString,
      ),
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
    );
  }
}
