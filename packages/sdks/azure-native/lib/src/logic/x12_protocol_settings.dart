// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x12_acknowledgement_settings.dart';
import 'x12_delimiter_overrides.dart';
import 'x12_envelope_override.dart';
import 'x12_envelope_settings.dart';
import 'x12_framing_settings.dart';
import 'x12_message_filter.dart';
import 'x12_message_identifier.dart';
import 'x12_processing_settings.dart';
import 'x12_schema_reference.dart';
import 'x12_security_settings.dart';
import 'x12_validation_override.dart';
import 'x12_validation_settings.dart';

/// The X12 agreement protocol settings.
class const X12ProtocolSettings({
  /// The X12 acknowledgment settings.
  required final pulumi.Input<X12AcknowledgementSettings>
  acknowledgementSettings,

  /// The X12 envelope override settings.
  final pulumi.Input<List<X12EnvelopeOverride>?>? envelopeOverrides,

  /// The X12 envelope settings.
  required final pulumi.Input<X12EnvelopeSettings> envelopeSettings,

  /// The X12 framing settings.
  required final pulumi.Input<X12FramingSettings> framingSettings,

  /// The X12 message filter.
  required final pulumi.Input<X12MessageFilter> messageFilter,

  /// The X12 message filter list.
  final pulumi.Input<List<X12MessageIdentifier>?>? messageFilterList,

  /// The X12 processing settings.
  required final pulumi.Input<X12ProcessingSettings> processingSettings,

  /// The X12 schema references.
  required final pulumi.Input<List<X12SchemaReference>> schemaReferences,

  /// The X12 security settings.
  required final pulumi.Input<X12SecuritySettings> securitySettings,

  /// The X12 validation override settings.
  final pulumi.Input<List<X12ValidationOverride>?>? validationOverrides,

  /// The X12 validation settings.
  required final pulumi.Input<X12ValidationSettings> validationSettings,

  /// The X12 delimiter override settings.
  final pulumi.Input<List<X12DelimiterOverrides>?>? x12DelimiterOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgementSettings':
          pulumi.Input.mapInputValue<
            X12AcknowledgementSettings,
            Map<String, dynamic>
          >(acknowledgementSettings, (value) => value.toMap()),
      'envelopeOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12EnvelopeOverride>,
            List<Map<String, dynamic>>
          >(
            envelopeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  X12EnvelopeOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envelopeSettings':
          pulumi.Input.mapInputValue<X12EnvelopeSettings, Map<String, dynamic>>(
            envelopeSettings,
            (value) => value.toMap(),
          ),
      'framingSettings':
          pulumi.Input.mapInputValue<X12FramingSettings, Map<String, dynamic>>(
            framingSettings,
            (value) => value.toMap(),
          ),
      'messageFilter':
          pulumi.Input.mapInputValue<X12MessageFilter, Map<String, dynamic>>(
            messageFilter,
            (value) => value.toMap(),
          ),
      'messageFilterList':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12MessageIdentifier>,
            List<Map<String, dynamic>>
          >(
            messageFilterList,
            (value) =>
                pulumi.Input.encodeList<
                  X12MessageIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processingSettings':
          pulumi.Input.mapInputValue<
            X12ProcessingSettings,
            Map<String, dynamic>
          >(processingSettings, (value) => value.toMap()),
      'schemaReferences':
          pulumi.Input.mapInputValue<
            List<X12SchemaReference>,
            List<Map<String, dynamic>>
          >(
            schemaReferences,
            (value) =>
                pulumi.Input.encodeList<
                  X12SchemaReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securitySettings':
          pulumi.Input.mapInputValue<X12SecuritySettings, Map<String, dynamic>>(
            securitySettings,
            (value) => value.toMap(),
          ),
      'validationOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12ValidationOverride>,
            List<Map<String, dynamic>>
          >(
            validationOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  X12ValidationOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationSettings':
          pulumi.Input.mapInputValue<
            X12ValidationSettings,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
      'x12DelimiterOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<X12DelimiterOverrides>,
            List<Map<String, dynamic>>
          >(
            x12DelimiterOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  X12DelimiterOverrides,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgementSettings: pulumi.decodeObjectInput(
        map['acknowledgementSettings'],
        X12AcknowledgementSettings.fromMap,
      ),
      envelopeOverrides: pulumi.decodeOptionalInput(
        map['envelopeOverrides'],
        (value) => pulumi.decodeObjectList(value, X12EnvelopeOverride.fromMap),
      ),
      envelopeSettings: pulumi.decodeObjectInput(
        map['envelopeSettings'],
        X12EnvelopeSettings.fromMap,
      ),
      framingSettings: pulumi.decodeObjectInput(
        map['framingSettings'],
        X12FramingSettings.fromMap,
      ),
      messageFilter: pulumi.decodeObjectInput(
        map['messageFilter'],
        X12MessageFilter.fromMap,
      ),
      messageFilterList: pulumi.decodeOptionalInput(
        map['messageFilterList'],
        (value) => pulumi.decodeObjectList(value, X12MessageIdentifier.fromMap),
      ),
      processingSettings: pulumi.decodeObjectInput(
        map['processingSettings'],
        X12ProcessingSettings.fromMap,
      ),
      schemaReferences: pulumi.decodeInput(
        map['schemaReferences'],
        (value) => pulumi.decodeObjectList(value, X12SchemaReference.fromMap),
      ),
      securitySettings: pulumi.decodeObjectInput(
        map['securitySettings'],
        X12SecuritySettings.fromMap,
      ),
      validationOverrides: pulumi.decodeOptionalInput(
        map['validationOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, X12ValidationOverride.fromMap),
      ),
      validationSettings: pulumi.decodeObjectInput(
        map['validationSettings'],
        X12ValidationSettings.fromMap,
      ),
      x12DelimiterOverrides: pulumi.decodeOptionalInput(
        map['x12DelimiterOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, X12DelimiterOverrides.fromMap),
      ),
    );
  }
}
