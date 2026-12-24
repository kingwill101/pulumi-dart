// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_preferences_response.dart';
import 'transport_preferences_response.dart';

/// Preferences related to the order
class const PreferencesResponse({
  /// Preferences related to the Encryption.
  final pulumi.Input<EncryptionPreferencesResponse?>? encryptionPreferences,

  /// Preferred data center region.
  final pulumi.Input<List<String>?>? preferredDataCenterRegion,

  /// Optional Preferences related to the reverse shipment logistics of the sku.
  final pulumi.Input<TransportPreferencesResponse?>?
  reverseTransportPreferences,

  /// Preferences related to the Access Tier of storage accounts.
  final pulumi.Input<List<String>?>? storageAccountAccessTierPreferences,

  /// Preferences related to the shipment logistics of the sku.
  final pulumi.Input<TransportPreferencesResponse?>? transportPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPreferencesResponse,
            Map<String, dynamic>
          >(encryptionPreferences, (value) => value.toMap()),
      'preferredDataCenterRegion': ?preferredDataCenterRegion,
      'reverseTransportPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            TransportPreferencesResponse,
            Map<String, dynamic>
          >(reverseTransportPreferences, (value) => value.toMap()),
      'storageAccountAccessTierPreferences':
          ?storageAccountAccessTierPreferences,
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
      preferredDataCenterRegion: pulumi.decodeOptionalInput(
        map['preferredDataCenterRegion'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reverseTransportPreferences: pulumi.decodeOptionalObjectInput(
        map['reverseTransportPreferences'],
        TransportPreferencesResponse.fromMap,
      ),
      storageAccountAccessTierPreferences: pulumi.decodeOptionalInput(
        map['storageAccountAccessTierPreferences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transportPreferences: pulumi.decodeOptionalObjectInput(
        map['transportPreferences'],
        TransportPreferencesResponse.fromMap,
      ),
    );
  }
}
