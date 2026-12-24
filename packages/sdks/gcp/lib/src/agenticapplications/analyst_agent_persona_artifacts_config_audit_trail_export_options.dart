// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigAuditTrailExportOptions({
  /// If true, append the audit trail to the final response.
  final pulumi.Input<bool?>? appendAuditTrail,

  /// If true, export the audit trail as a separate artifact.
  final pulumi.Input<bool?>? exportAuditTrailArtifact,

  /// Format for audit trail export.
  /// Possible values:
  /// MARKDOWN
  /// HTML
  /// PDF
  final pulumi.Input<String?>? exportFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendAuditTrail': ?appendAuditTrail,
      'exportAuditTrailArtifact': ?exportAuditTrailArtifact,
      'exportFormat': ?exportFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendAuditTrail: pulumi.decodeOptionalInput(
        map['appendAuditTrail'],
        pulumi.decodeBool,
      ),
      exportAuditTrailArtifact: pulumi.decodeOptionalInput(
        map['exportAuditTrailArtifact'],
        pulumi.decodeBool,
      ),
      exportFormat: pulumi.decodeOptionalInput(
        map['exportFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
