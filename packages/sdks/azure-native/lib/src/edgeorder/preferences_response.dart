// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_preferences_response.dart';
import 'management_resource_preferences_response.dart';
import 'notification_preference_response.dart';
import 'term_commitment_preferences_response.dart';
import 'transport_preferences_response.dart';

/// Preferences related to the order.
class const PreferencesResponse({
  /// Preferences related to the Encryption.
  final pulumi.Input<EncryptionPreferencesResponse?>? encryptionPreferences,

  /// Preferences related to the Management resource.
  final pulumi.Input<ManagementResourcePreferencesResponse?>?
  managementResourcePreferences,

  /// Notification preferences.
  final pulumi.Input<List<NotificationPreferenceResponse>?>?
  notificationPreferences,

  /// Preferences related to the Term commitment.
  final pulumi.Input<TermCommitmentPreferencesResponse?>?
  termCommitmentPreferences,

  /// Preferences related to the shipment logistics of the order.
  final pulumi.Input<TransportPreferencesResponse?>? transportPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPreferencesResponse,
            Map<String, dynamic>
          >(encryptionPreferences, (value) => value.toMap()),
      'managementResourcePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementResourcePreferencesResponse,
            Map<String, dynamic>
          >(managementResourcePreferences, (value) => value.toMap()),
      'notificationPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationPreferenceResponse>,
            List<Map<String, dynamic>>
          >(
            notificationPreferences,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationPreferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'termCommitmentPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            TermCommitmentPreferencesResponse,
            Map<String, dynamic>
          >(termCommitmentPreferences, (value) => value.toMap()),
      'transportPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            TransportPreferencesResponse,
            Map<String, dynamic>
          >(transportPreferences, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionPreferences: pulumi.decodeOptionalObjectInput(
        map['encryptionPreferences'],
        EncryptionPreferencesResponse.fromMap,
      ),
      managementResourcePreferences: pulumi.decodeOptionalObjectInput(
        map['managementResourcePreferences'],
        ManagementResourcePreferencesResponse.fromMap,
      ),
      notificationPreferences: pulumi.decodeOptionalInput(
        map['notificationPreferences'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationPreferenceResponse.fromMap,
        ),
      ),
      termCommitmentPreferences: pulumi.decodeOptionalObjectInput(
        map['termCommitmentPreferences'],
        TermCommitmentPreferencesResponse.fromMap,
      ),
      transportPreferences: pulumi.decodeOptionalObjectInput(
        map['transportPreferences'],
        TransportPreferencesResponse.fromMap,
      ),
    );
  }
}
