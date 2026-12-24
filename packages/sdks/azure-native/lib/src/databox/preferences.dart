// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_preferences.dart';
import 'transport_preferences.dart';

/// Preferences related to the order
class const Preferences({
  /// Preferences related to the Encryption.
  final pulumi.Input<EncryptionPreferences?>? encryptionPreferences,

  /// Preferred data center region.
  final pulumi.Input<List<String>?>? preferredDataCenterRegion,

  /// Optional Preferences related to the reverse shipment logistics of the sku.
  final pulumi.Input<TransportPreferences?>? reverseTransportPreferences,

  /// Preferences related to the Access Tier of storage accounts.
  final pulumi.Input<List<dynamic>?>? storageAccountAccessTierPreferences,

  /// Preferences related to the shipment logistics of the sku.
  final pulumi.Input<TransportPreferences?>? transportPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPreferences,
            Map<String, dynamic>
          >(encryptionPreferences, (value) => value.toMap()),
      'preferredDataCenterRegion': ?preferredDataCenterRegion,
      'reverseTransportPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            TransportPreferences,
            Map<String, dynamic>
          >(reverseTransportPreferences, (value) => value.toMap()),
      'storageAccountAccessTierPreferences':
          ?storageAccountAccessTierPreferences,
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
      preferredDataCenterRegion: pulumi.decodeOptionalInput(
        map['preferredDataCenterRegion'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reverseTransportPreferences: pulumi.decodeOptionalObjectInput(
        map['reverseTransportPreferences'],
        TransportPreferences.fromMap,
      ),
      storageAccountAccessTierPreferences: pulumi.decodeOptionalInput(
        map['storageAccountAccessTierPreferences'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      transportPreferences: pulumi.decodeOptionalObjectInput(
        map['transportPreferences'],
        TransportPreferences.fromMap,
      ),
    );
  }
}
