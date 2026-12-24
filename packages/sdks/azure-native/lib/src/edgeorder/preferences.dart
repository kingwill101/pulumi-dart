// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_preferences.dart';
import 'management_resource_preferences.dart';
import 'notification_preference.dart';
import 'term_commitment_preferences.dart';
import 'transport_preferences.dart';

/// Preferences related to the order.
class const Preferences({
  /// Preferences related to the Encryption.
  final pulumi.Input<EncryptionPreferences?>? encryptionPreferences,

  /// Preferences related to the Management resource.
  final pulumi.Input<ManagementResourcePreferences?>?
  managementResourcePreferences,

  /// Notification preferences.
  final pulumi.Input<List<NotificationPreference>?>? notificationPreferences,

  /// Preferences related to the Term commitment.
  final pulumi.Input<TermCommitmentPreferences?>? termCommitmentPreferences,

  /// Preferences related to the shipment logistics of the order.
  final pulumi.Input<TransportPreferences?>? transportPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPreferences,
            Map<String, dynamic>
          >(encryptionPreferences, (value) => value.toMap()),
      'managementResourcePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementResourcePreferences,
            Map<String, dynamic>
          >(managementResourcePreferences, (value) => value.toMap()),
      'notificationPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationPreference>,
            List<Map<String, dynamic>>
          >(
            notificationPreferences,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationPreference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'termCommitmentPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            TermCommitmentPreferences,
            Map<String, dynamic>
          >(termCommitmentPreferences, (value) => value.toMap()),
      'transportPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            TransportPreferences,
            Map<String, dynamic>
          >(transportPreferences, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionPreferences: pulumi.decodeOptionalObjectInput(
        map['encryptionPreferences'],
        EncryptionPreferences.fromMap,
      ),
      managementResourcePreferences: pulumi.decodeOptionalObjectInput(
        map['managementResourcePreferences'],
        ManagementResourcePreferences.fromMap,
      ),
      notificationPreferences: pulumi.decodeOptionalInput(
        map['notificationPreferences'],
        (value) =>
            pulumi.decodeObjectList(value, NotificationPreference.fromMap),
      ),
      termCommitmentPreferences: pulumi.decodeOptionalObjectInput(
        map['termCommitmentPreferences'],
        TermCommitmentPreferences.fromMap,
      ),
      transportPreferences: pulumi.decodeOptionalObjectInput(
        map['transportPreferences'],
        TransportPreferences.fromMap,
      ),
    );
  }
}
