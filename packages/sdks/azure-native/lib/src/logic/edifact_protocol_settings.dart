// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edifact_acknowledgement_settings.dart';
import 'edifact_delimiter_override.dart';
import 'edifact_envelope_override.dart';
import 'edifact_envelope_settings.dart';
import 'edifact_framing_settings.dart';
import 'edifact_message_filter.dart';
import 'edifact_message_identifier.dart';
import 'edifact_processing_settings.dart';
import 'edifact_schema_reference.dart';
import 'edifact_validation_override.dart';
import 'edifact_validation_settings.dart';

/// The Edifact agreement protocol settings.
class const EdifactProtocolSettings({
  /// The EDIFACT acknowledgement settings.
  required final pulumi.Input<EdifactAcknowledgementSettings>
  acknowledgementSettings,

  /// The EDIFACT delimiter override settings.
  final pulumi.Input<List<EdifactDelimiterOverride>?>?
  edifactDelimiterOverrides,

  /// The EDIFACT envelope override settings.
  final pulumi.Input<List<EdifactEnvelopeOverride>?>? envelopeOverrides,

  /// The EDIFACT envelope settings.
  required final pulumi.Input<EdifactEnvelopeSettings> envelopeSettings,

  /// The EDIFACT framing settings.
  required final pulumi.Input<EdifactFramingSettings> framingSettings,

  /// The EDIFACT message filter.
  required final pulumi.Input<EdifactMessageFilter> messageFilter,

  /// The EDIFACT message filter list.
  final pulumi.Input<List<EdifactMessageIdentifier>?>? messageFilterList,

  /// The EDIFACT processing Settings.
  required final pulumi.Input<EdifactProcessingSettings> processingSettings,

  /// The EDIFACT schema references.
  required final pulumi.Input<List<EdifactSchemaReference>> schemaReferences,

  /// The EDIFACT validation override settings.
  final pulumi.Input<List<EdifactValidationOverride>?>? validationOverrides,

  /// The EDIFACT validation settings.
  required final pulumi.Input<EdifactValidationSettings> validationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgementSettings':
          pulumi.Input.mapInputValue<
            EdifactAcknowledgementSettings,
            Map<String, dynamic>
          >(acknowledgementSettings, (value) => value.toMap()),
      'edifactDelimiterOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<EdifactDelimiterOverride>,
            List<Map<String, dynamic>>
          >(
            edifactDelimiterOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  EdifactDelimiterOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envelopeOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<EdifactEnvelopeOverride>,
            List<Map<String, dynamic>>
          >(
            envelopeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  EdifactEnvelopeOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envelopeSettings':
          pulumi.Input.mapInputValue<
            EdifactEnvelopeSettings,
            Map<String, dynamic>
          >(envelopeSettings, (value) => value.toMap()),
      'framingSettings':
          pulumi.Input.mapInputValue<
            EdifactFramingSettings,
            Map<String, dynamic>
          >(framingSettings, (value) => value.toMap()),
      'messageFilter':
          pulumi.Input.mapInputValue<
            EdifactMessageFilter,
            Map<String, dynamic>
          >(messageFilter, (value) => value.toMap()),
      'messageFilterList':
          ?pulumi.Input.mapOptionalInputValue<
            List<EdifactMessageIdentifier>,
            List<Map<String, dynamic>>
          >(
            messageFilterList,
            (value) =>
                pulumi.Input.encodeList<
                  EdifactMessageIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processingSettings':
          pulumi.Input.mapInputValue<
            EdifactProcessingSettings,
            Map<String, dynamic>
          >(processingSettings, (value) => value.toMap()),
      'schemaReferences':
          pulumi.Input.mapInputValue<
            List<EdifactSchemaReference>,
            List<Map<String, dynamic>>
          >(
            schemaReferences,
            (value) =>
                pulumi.Input.encodeList<
                  EdifactSchemaReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<EdifactValidationOverride>,
            List<Map<String, dynamic>>
          >(
            validationOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  EdifactValidationOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationSettings':
          pulumi.Input.mapInputValue<
            EdifactValidationSettings,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgementSettings: pulumi.decodeObjectInput(
        map['acknowledgementSettings'],
        EdifactAcknowledgementSettings.fromMap,
      ),
      edifactDelimiterOverrides: pulumi.decodeOptionalInput(
        map['edifactDelimiterOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, EdifactDelimiterOverride.fromMap),
      ),
      envelopeOverrides: pulumi.decodeOptionalInput(
        map['envelopeOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, EdifactEnvelopeOverride.fromMap),
      ),
      envelopeSettings: pulumi.decodeObjectInput(
        map['envelopeSettings'],
        EdifactEnvelopeSettings.fromMap,
      ),
      framingSettings: pulumi.decodeObjectInput(
        map['framingSettings'],
        EdifactFramingSettings.fromMap,
      ),
      messageFilter: pulumi.decodeObjectInput(
        map['messageFilter'],
        EdifactMessageFilter.fromMap,
      ),
      messageFilterList: pulumi.decodeOptionalInput(
        map['messageFilterList'],
        (value) =>
            pulumi.decodeObjectList(value, EdifactMessageIdentifier.fromMap),
      ),
      processingSettings: pulumi.decodeObjectInput(
        map['processingSettings'],
        EdifactProcessingSettings.fromMap,
      ),
      schemaReferences: pulumi.decodeInput(
        map['schemaReferences'],
        (value) =>
            pulumi.decodeObjectList(value, EdifactSchemaReference.fromMap),
      ),
      validationOverrides: pulumi.decodeOptionalInput(
        map['validationOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, EdifactValidationOverride.fromMap),
      ),
      validationSettings: pulumi.decodeObjectInput(
        map['validationSettings'],
        EdifactValidationSettings.fromMap,
      ),
    );
  }
}
