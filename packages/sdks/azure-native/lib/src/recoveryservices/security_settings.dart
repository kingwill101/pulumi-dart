// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'immutability_settings.dart';
import 'soft_delete_settings.dart';

/// Security Settings of the vault
class const SecuritySettings({
  /// Immutability Settings of a vault
  final pulumi.Input<ImmutabilitySettings?>? immutabilitySettings,

  /// Soft delete Settings of a vault
  final pulumi.Input<SoftDeleteSettings?>? softDeleteSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
