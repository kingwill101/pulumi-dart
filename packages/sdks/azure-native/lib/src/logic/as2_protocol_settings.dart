// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_acknowledgement_connection_settings.dart';
import 'as2_envelope_settings.dart';
import 'as2_error_settings.dart';
import 'as2_mdn_settings.dart';
import 'as2_message_connection_settings.dart';
import 'as2_security_settings.dart';
import 'as2_validation_settings.dart';

/// The AS2 agreement protocol settings.
class const AS2ProtocolSettings({
  /// The acknowledgement connection settings.
  required final pulumi.Input<AS2AcknowledgementConnectionSettings>
  acknowledgementConnectionSettings,

  /// The envelope settings.
  required final pulumi.Input<AS2EnvelopeSettings> envelopeSettings,

  /// The error settings.
  required final pulumi.Input<AS2ErrorSettings> errorSettings,

  /// The MDN settings.
  required final pulumi.Input<AS2MdnSettings> mdnSettings,

  /// The message connection settings.
  required final pulumi.Input<AS2MessageConnectionSettings>
  messageConnectionSettings,

  /// The security settings.
  required final pulumi.Input<AS2SecuritySettings> securitySettings,

  /// The validation settings.
  required final pulumi.Input<AS2ValidationSettings> validationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgementConnectionSettings':
          pulumi.Input.mapInputValue<
            AS2AcknowledgementConnectionSettings,
            Map<String, dynamic>
          >(acknowledgementConnectionSettings, (value) => value.toMap()),
      'envelopeSettings':
          pulumi.Input.mapInputValue<AS2EnvelopeSettings, Map<String, dynamic>>(
            envelopeSettings,
            (value) => value.toMap(),
          ),
      'errorSettings':
          pulumi.Input.mapInputValue<AS2ErrorSettings, Map<String, dynamic>>(
            errorSettings,
            (value) => value.toMap(),
          ),
      'mdnSettings':
          pulumi.Input.mapInputValue<AS2MdnSettings, Map<String, dynamic>>(
            mdnSettings,
            (value) => value.toMap(),
          ),
      'messageConnectionSettings':
          pulumi.Input.mapInputValue<
            AS2MessageConnectionSettings,
            Map<String, dynamic>
          >(messageConnectionSettings, (value) => value.toMap()),
      'securitySettings':
          pulumi.Input.mapInputValue<AS2SecuritySettings, Map<String, dynamic>>(
            securitySettings,
            (value) => value.toMap(),
          ),
      'validationSettings':
          pulumi.Input.mapInputValue<
            AS2ValidationSettings,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgementConnectionSettings: pulumi.decodeObjectInput(
        map['acknowledgementConnectionSettings'],
        AS2AcknowledgementConnectionSettings.fromMap,
      ),
      envelopeSettings: pulumi.decodeObjectInput(
        map['envelopeSettings'],
        AS2EnvelopeSettings.fromMap,
      ),
      errorSettings: pulumi.decodeObjectInput(
        map['errorSettings'],
        AS2ErrorSettings.fromMap,
      ),
      mdnSettings: pulumi.decodeObjectInput(
        map['mdnSettings'],
        AS2MdnSettings.fromMap,
      ),
      messageConnectionSettings: pulumi.decodeObjectInput(
        map['messageConnectionSettings'],
        AS2MessageConnectionSettings.fromMap,
      ),
      securitySettings: pulumi.decodeObjectInput(
        map['securitySettings'],
        AS2SecuritySettings.fromMap,
      ),
      validationSettings: pulumi.decodeObjectInput(
        map['validationSettings'],
        AS2ValidationSettings.fromMap,
      ),
    );
  }
}
