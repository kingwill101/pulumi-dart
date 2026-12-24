// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_settings.dart';
import 'immutability_settings.dart';
import 'soft_delete_settings.dart';

/// Class containing security settings of vault
class const SecuritySettings({
  /// Customer Managed Key details of the resource.
  final pulumi.Input<EncryptionSettings?>? encryptionSettings,

  /// Immutability Settings at vault level
  final pulumi.Input<ImmutabilitySettings?>? immutabilitySettings,

  /// Soft delete related settings
  final pulumi.Input<SoftDeleteSettings?>? softDeleteSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'immutabilitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            ImmutabilitySettings,
            Map<String, dynamic>
          >(immutabilitySettings, (value) => value.toMap()),
      'softDeleteSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SoftDeleteSettings,
            Map<String, dynamic>
          >(softDeleteSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        EncryptionSettings.fromMap,
      ),
      immutabilitySettings: pulumi.decodeOptionalObjectInput(
        map['immutabilitySettings'],
        ImmutabilitySettings.fromMap,
      ),
      softDeleteSettings: pulumi.decodeOptionalObjectInput(
        map['softDeleteSettings'],
        SoftDeleteSettings.fromMap,
      ),
    );
  }
}
