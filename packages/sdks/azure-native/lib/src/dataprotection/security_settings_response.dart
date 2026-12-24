// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_settings_response.dart';
import 'immutability_settings_response.dart';
import 'soft_delete_settings_response.dart';

/// Class containing security settings of vault
class const SecuritySettingsResponse({
  /// Customer Managed Key details of the resource.
  final pulumi.Input<EncryptionSettingsResponse?>? encryptionSettings,

  /// Immutability Settings at vault level
  final pulumi.Input<ImmutabilitySettingsResponse?>? immutabilitySettings,

  /// Soft delete related settings
  final pulumi.Input<SoftDeleteSettingsResponse?>? softDeleteSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionSettingsResponse,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'immutabilitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            ImmutabilitySettingsResponse,
            Map<String, dynamic>
          >(immutabilitySettings, (value) => value.toMap()),
      'softDeleteSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SoftDeleteSettingsResponse,
            Map<String, dynamic>
          >(softDeleteSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        EncryptionSettingsResponse.fromMap,
      ),
      immutabilitySettings: pulumi.decodeOptionalObjectInput(
        map['immutabilitySettings'],
        ImmutabilitySettingsResponse.fromMap,
      ),
      softDeleteSettings: pulumi.decodeOptionalObjectInput(
        map['softDeleteSettings'],
        SoftDeleteSettingsResponse.fromMap,
      ),
    );
  }
}
