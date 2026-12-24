// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x12_acknowledgement_settings_response.dart';
import 'x12_delimiter_overrides_response.dart';
import 'x12_envelope_override_response.dart';
import 'x12_envelope_settings_response.dart';
import 'x12_framing_settings_response.dart';
import 'x12_message_filter_response.dart';
import 'x12_message_identifier_response.dart';
import 'x12_processing_settings_response.dart';
import 'x12_schema_reference_response.dart';
import 'x12_security_settings_response.dart';
import 'x12_validation_override_response.dart';
import 'x12_validation_settings_response.dart';

/// The X12 agreement protocol settings.
class const X12ProtocolSettingsResponse({
  /// The X12 acknowledgment settings.
  required final pulumi.Input<X12AcknowledgementSettingsResponse>
  acknowledgementSettings,

  /// The X12 envelope override settings.
  final pulumi.Input<List<X12EnvelopeOverrideResponse>?>? envelopeOverrides,

  /// The X12 envelope settings.
  required final pulumi.Input<X12EnvelopeSettingsResponse> envelopeSettings,

  /// The X12 framing settings.
  required final pulumi.Input<X12FramingSettingsResponse> framingSettings,

  /// The X12 message filter.
  required final pulumi.Input<X12MessageFilterResponse> messageFilter,

  /// The X12 message filter list.
  final pulumi.Input<List<X12MessageIdentifierResponse>?>? messageFilterList,

  /// The X12 processing settings.
  required final pulumi.Input<X12ProcessingSettingsResponse> processingSettings,

  /// The X12 schema references.
  required final pulumi.Input<List<X12SchemaReferenceResponse>>
  schemaReferences,

  /// The X12 security settings.
  required final pulumi.Input<X12SecuritySettingsResponse> securitySettings,

  /// The X12 validation override settings.
  final pulumi.Input<List<X12ValidationOverrideResponse>?>? validationOverrides,

  /// The X12 validation settings.
  required final pulumi.Input<X12ValidationSettingsResponse> validationSettings,

  /// The X12 delimiter override settings.
  final pulumi.Input<List<X12DelimiterOverridesResponse>?>?
  x12DelimiterOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgementSettings':
          pulumi.Input.mapInputValue<
            X12AcknowledgementSettingsResponse,
            Map<String, dynamic>
          >(acknowledgementSettings, (value) => value.toMap()),
      'envelopeOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12EnvelopeOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            envelopeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  X12EnvelopeOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envelopeSettings':
          pulumi.Input.mapInputValue<
            X12EnvelopeSettingsResponse,
            Map<String, dynamic>
          >(envelopeSettings, (value) => value.toMap()),
      'framingSettings':
          pulumi.Input.mapInputValue<
            X12FramingSettingsResponse,
            Map<String, dynamic>
          >(framingSettings, (value) => value.toMap()),
      'messageFilter':
          pulumi.Input.mapInputValue<
            X12MessageFilterResponse,
            Map<String, dynamic>
          >(messageFilter, (value) => value.toMap()),
      'messageFilterList':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12MessageIdentifierResponse>,
            List<Map<String, dynamic>>
          >(
            messageFilterList,
            (value) =>
                pulumi.Input.encodeList<
                  X12MessageIdentifierResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processingSettings':
          pulumi.Input.mapInputValue<
            X12ProcessingSettingsResponse,
            Map<String, dynamic>
          >(processingSettings, (value) => value.toMap()),
      'schemaReferences':
          pulumi.Input.mapInputValue<
            List<X12SchemaReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            schemaReferences,
            (value) =>
                pulumi.Input.encodeList<
                  X12SchemaReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securitySettings':
          pulumi.Input.mapInputValue<
            X12SecuritySettingsResponse,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'validationOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12ValidationOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            validationOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  X12ValidationOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationSettings':
          pulumi.Input.mapInputValue<
            X12ValidationSettingsResponse,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
      'x12DelimiterOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12DelimiterOverridesResponse>,
            List<Map<String, dynamic>>
          >(
            x12DelimiterOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  X12DelimiterOverridesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgementSettings: pulumi.decodeObjectInput(
        map['acknowledgementSettings'],
        X12AcknowledgementSettingsResponse.fromMap,
      ),
      envelopeOverrides: pulumi.decodeOptionalInput(
        map['envelopeOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, X12EnvelopeOverrideResponse.fromMap),
      ),
      envelopeSettings: pulumi.decodeObjectInput(
        map['envelopeSettings'],
        X12EnvelopeSettingsResponse.fromMap,
      ),
      framingSettings: pulumi.decodeObjectInput(
        map['framingSettings'],
        X12FramingSettingsResponse.fromMap,
      ),
      messageFilter: pulumi.decodeObjectInput(
        map['messageFilter'],
        X12MessageFilterResponse.fromMap,
      ),
      messageFilterList: pulumi.decodeOptionalInput(
        map['messageFilterList'],
        (value) => pulumi.decodeObjectList(
          value,
          X12MessageIdentifierResponse.fromMap,
        ),
      ),
      processingSettings: pulumi.decodeObjectInput(
        map['processingSettings'],
        X12ProcessingSettingsResponse.fromMap,
      ),
      schemaReferences: pulumi.decodeInput(
        map['schemaReferences'],
        (value) =>
            pulumi.decodeObjectList(value, X12SchemaReferenceResponse.fromMap),
      ),
      securitySettings: pulumi.decodeObjectInput(
        map['securitySettings'],
        X12SecuritySettingsResponse.fromMap,
      ),
      validationOverrides: pulumi.decodeOptionalInput(
        map['validationOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          X12ValidationOverrideResponse.fromMap,
        ),
      ),
      validationSettings: pulumi.decodeObjectInput(
        map['validationSettings'],
        X12ValidationSettingsResponse.fromMap,
      ),
      x12DelimiterOverrides: pulumi.decodeOptionalInput(
        map['x12DelimiterOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          X12DelimiterOverridesResponse.fromMap,
        ),
      ),
    );
  }
}
