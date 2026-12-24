// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_acknowledgement_connection_settings_response.dart';
import 'as2_envelope_settings_response.dart';
import 'as2_error_settings_response.dart';
import 'as2_mdn_settings_response.dart';
import 'as2_message_connection_settings_response.dart';
import 'as2_security_settings_response.dart';
import 'as2_validation_settings_response.dart';

/// The AS2 agreement protocol settings.
class const AS2ProtocolSettingsResponse({
  /// The acknowledgement connection settings.
  required final pulumi.Input<AS2AcknowledgementConnectionSettingsResponse>
  acknowledgementConnectionSettings,

  /// The envelope settings.
  required final pulumi.Input<AS2EnvelopeSettingsResponse> envelopeSettings,

  /// The error settings.
  required final pulumi.Input<AS2ErrorSettingsResponse> errorSettings,

  /// The MDN settings.
  required final pulumi.Input<AS2MdnSettingsResponse> mdnSettings,

  /// The message connection settings.
  required final pulumi.Input<AS2MessageConnectionSettingsResponse>
  messageConnectionSettings,

  /// The security settings.
  required final pulumi.Input<AS2SecuritySettingsResponse> securitySettings,

  /// The validation settings.
  required final pulumi.Input<AS2ValidationSettingsResponse> validationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgementConnectionSettings':
          pulumi.Input.mapInputValue<
            AS2AcknowledgementConnectionSettingsResponse,
            Map<String, dynamic>
          >(acknowledgementConnectionSettings, (value) => value.toMap()),
      'envelopeSettings':
          pulumi.Input.mapInputValue<
            AS2EnvelopeSettingsResponse,
            Map<String, dynamic>
          >(envelopeSettings, (value) => value.toMap()),
      'errorSettings':
          pulumi.Input.mapInputValue<
            AS2ErrorSettingsResponse,
            Map<String, dynamic>
          >(errorSettings, (value) => value.toMap()),
      'mdnSettings':
          pulumi.Input.mapInputValue<
            AS2MdnSettingsResponse,
            Map<String, dynamic>
          >(mdnSettings, (value) => value.toMap()),
      'messageConnectionSettings':
          pulumi.Input.mapInputValue<
            AS2MessageConnectionSettingsResponse,
            Map<String, dynamic>
          >(messageConnectionSettings, (value) => value.toMap()),
      'securitySettings':
          pulumi.Input.mapInputValue<
            AS2SecuritySettingsResponse,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'validationSettings':
          pulumi.Input.mapInputValue<
            AS2ValidationSettingsResponse,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgementConnectionSettings: pulumi.decodeObjectInput(
        map['acknowledgementConnectionSettings'],
        AS2AcknowledgementConnectionSettingsResponse.fromMap,
      ),
      envelopeSettings: pulumi.decodeObjectInput(
        map['envelopeSettings'],
        AS2EnvelopeSettingsResponse.fromMap,
      ),
      errorSettings: pulumi.decodeObjectInput(
        map['errorSettings'],
        AS2ErrorSettingsResponse.fromMap,
      ),
      mdnSettings: pulumi.decodeObjectInput(
        map['mdnSettings'],
        AS2MdnSettingsResponse.fromMap,
      ),
      messageConnectionSettings: pulumi.decodeObjectInput(
        map['messageConnectionSettings'],
        AS2MessageConnectionSettingsResponse.fromMap,
      ),
      securitySettings: pulumi.decodeObjectInput(
        map['securitySettings'],
        AS2SecuritySettingsResponse.fromMap,
      ),
      validationSettings: pulumi.decodeObjectInput(
        map['validationSettings'],
        AS2ValidationSettingsResponse.fromMap,
      ),
    );
  }
}
