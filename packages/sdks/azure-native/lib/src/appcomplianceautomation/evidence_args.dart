// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_evidence_args_doc}
/// The set of arguments for Evidence.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_evidence_args_doc}
class const EvidenceArgs({
  /// Control id.
  final pulumi.Input<String?>? controlId,

  /// The evidence name.
  final pulumi.Input<String?>? evidenceName,

  /// Evidence type.
  final pulumi.Input<dynamic>? evidenceType,

  /// Extra data considered as evidence.
  final pulumi.Input<String?>? extraData,

  /// The path of the file in storage.
  required final pulumi.Input<String> filePath,

  /// The offerGuid which mapping to the reports.
  final pulumi.Input<String?>? offerGuid,

  /// The tenant id of the report creator.
  final pulumi.Input<String?>? reportCreatorTenantId,

  /// Report Name.
  required final pulumi.Input<String> reportName,

  /// Responsibility id.
  final pulumi.Input<String?>? responsibilityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlId': ?controlId,
      'evidenceName': ?evidenceName,
      'evidenceType': ?evidenceType,
      'extraData': ?extraData,
      'filePath': filePath,
      'offerGuid': ?offerGuid,
      'reportCreatorTenantId': ?reportCreatorTenantId,
      'reportName': reportName,
      'responsibilityId': ?responsibilityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlId: pulumi.decodeOptionalInput(
        map['controlId'],
        pulumi.decodeString,
      ),
      evidenceName: pulumi.decodeOptionalInput(
        map['evidenceName'],
        pulumi.decodeString,
      ),
      evidenceType: pulumi.decodeOptionalInput(
        map['evidenceType'],
        (value) => value,
      ),
      extraData: pulumi.decodeOptionalInput(
        map['extraData'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      offerGuid: pulumi.decodeOptionalInput(
        map['offerGuid'],
        pulumi.decodeString,
      ),
      reportCreatorTenantId: pulumi.decodeOptionalInput(
        map['reportCreatorTenantId'],
        pulumi.decodeString,
      ),
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      responsibilityId: pulumi.decodeOptionalInput(
        map['responsibilityId'],
        pulumi.decodeString,
      ),
    );
  }
}
