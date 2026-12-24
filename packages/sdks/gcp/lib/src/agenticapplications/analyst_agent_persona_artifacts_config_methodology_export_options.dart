// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigMethodologyExportOptions({
  /// If true, append the detailed methodology to the final response.
  final pulumi.Input<bool?>? appendMethodology,

  /// Format for methodology export.
  /// Possible values:
  /// MARKDOWN
  /// HTML
  /// PDF
  final pulumi.Input<String?>? exportFormat,

  /// If true, export the detailed methodology as a separate artifact.
  final pulumi.Input<bool?>? exportMethodologyArtifact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendMethodology': ?appendMethodology,
      'exportFormat': ?exportFormat,
      'exportMethodologyArtifact': ?exportMethodologyArtifact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendMethodology: pulumi.decodeOptionalInput(
        map['appendMethodology'],
        pulumi.decodeBool,
      ),
      exportFormat: pulumi.decodeOptionalInput(
        map['exportFormat'],
        pulumi.decodeString,
      ),
      exportMethodologyArtifact: pulumi.decodeOptionalInput(
        map['exportMethodologyArtifact'],
        pulumi.decodeBool,
      ),
    );
  }
}
