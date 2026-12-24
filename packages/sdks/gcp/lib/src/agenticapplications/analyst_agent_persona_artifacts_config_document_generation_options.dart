// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_document_generation_options_document_example.dart';

class const AnalystAgentPersonaArtifactsConfigDocumentGenerationOptions({
  /// Examples for document generation.
  final pulumi.Input<
    List<
      AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExample
    >?
  >?
  documentExamples,

  /// Format for document export.
  /// Possible values:
  /// PDF
  /// DOCX
  /// GOOGLE_DOCS
  final pulumi.Input<String?>? exportFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentExamples':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExample
            >,
            List<Map<String, dynamic>>
          >(
            documentExamples,
            (value) =>
                pulumi.Input.encodeList<
                  AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exportFormat': ?exportFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentExamples: pulumi.decodeOptionalInput(
        map['documentExamples'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExample
              .fromMap,
        ),
      ),
      exportFormat: pulumi.decodeOptionalInput(
        map['exportFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
