// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_audit_trail_export_options.dart';
import 'analyst_agent_persona_artifacts_config_document_generation_options.dart';
import 'analyst_agent_persona_artifacts_config_methodology_export_options.dart';
import 'analyst_agent_persona_artifacts_config_slide_generation_options.dart';
import 'analyst_agent_persona_artifacts_config_visualization_options.dart';

class const AnalystAgentPersonaArtifactsConfig({
  /// Options for audit trail export.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigAuditTrailExportOptions?
  >?
  auditTrailExportOptions,

  /// Options for document generation.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigDocumentGenerationOptions?
  >?
  documentGenerationOptions,

  /// Options for methodology export.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigMethodologyExportOptions?
  >?
  methodologyExportOptions,

  /// Options for slide generation.
  final pulumi.Input<AnalystAgentPersonaArtifactsConfigSlideGenerationOptions?>?
  slideGenerationOptions,

  /// Options for visualizations.
  final pulumi.Input<AnalystAgentPersonaArtifactsConfigVisualizationOptions?>?
  visualizationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditTrailExportOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigAuditTrailExportOptions,
            Map<String, dynamic>
          >(auditTrailExportOptions, (value) => value.toMap()),
      'documentGenerationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigDocumentGenerationOptions,
            Map<String, dynamic>
          >(documentGenerationOptions, (value) => value.toMap()),
      'methodologyExportOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigMethodologyExportOptions,
            Map<String, dynamic>
          >(methodologyExportOptions, (value) => value.toMap()),
      'slideGenerationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigSlideGenerationOptions,
            Map<String, dynamic>
          >(slideGenerationOptions, (value) => value.toMap()),
      'visualizationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptions,
            Map<String, dynamic>
          >(visualizationOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditTrailExportOptions: pulumi.decodeOptionalObjectInput(
        map['auditTrailExportOptions'],
        AnalystAgentPersonaArtifactsConfigAuditTrailExportOptions.fromMap,
      ),
      documentGenerationOptions: pulumi.decodeOptionalObjectInput(
        map['documentGenerationOptions'],
        AnalystAgentPersonaArtifactsConfigDocumentGenerationOptions.fromMap,
      ),
      methodologyExportOptions: pulumi.decodeOptionalObjectInput(
        map['methodologyExportOptions'],
        AnalystAgentPersonaArtifactsConfigMethodologyExportOptions.fromMap,
      ),
      slideGenerationOptions: pulumi.decodeOptionalObjectInput(
        map['slideGenerationOptions'],
        AnalystAgentPersonaArtifactsConfigSlideGenerationOptions.fromMap,
      ),
      visualizationOptions: pulumi.decodeOptionalObjectInput(
        map['visualizationOptions'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptions.fromMap,
      ),
    );
  }
}
