// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_override_configuration_document_sensitive_data_configuration_pii_entities_configuration.dart';

class const ProjectOverrideConfigurationDocumentSensitiveDataConfiguration({
  /// Whether to detect or detect and redact sensitive data. Valid values: `DETECTION`, `DETECTION_AND_REDACTION`.
  required final pulumi.Input<String> detectionMode,

  /// Set of outputs to scan for sensitive data. Valid values: `STANDARD`, `CUSTOM`.
  final pulumi.Input<List<String>?>? detectionScopes,

  /// PII entity settings. See `piiEntitiesConfiguration` Block below.
  final pulumi.Input<
    ProjectOverrideConfigurationDocumentSensitiveDataConfigurationPiiEntitiesConfiguration?
  >?
  piiEntitiesConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectionMode': detectionMode,
      'detectionScopes': ?detectionScopes,
      'piiEntitiesConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationDocumentSensitiveDataConfigurationPiiEntitiesConfiguration,
            Map<String, dynamic>
          >(piiEntitiesConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectionMode: pulumi.decodeInput(
        map['detectionMode'],
        pulumi.decodeString,
      ),
      detectionScopes: pulumi.decodeOptionalInput(
        map['detectionScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      piiEntitiesConfiguration: pulumi.decodeOptionalObjectInput(
        map['piiEntitiesConfiguration'],
        ProjectOverrideConfigurationDocumentSensitiveDataConfigurationPiiEntitiesConfiguration
            .fromMap,
      ),
    );
  }
}
