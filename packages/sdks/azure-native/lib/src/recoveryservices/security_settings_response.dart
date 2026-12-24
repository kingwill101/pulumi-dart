// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'immutability_settings_response.dart';
import 'soft_delete_settings_response.dart';

/// Security Settings of the vault
class const SecuritySettingsResponse({
  /// Immutability Settings of a vault
  final pulumi.Input<ImmutabilitySettingsResponse?>? immutabilitySettings,

  /// MUA Settings of a vault
  required final pulumi.Input<String> multiUserAuthorization,

  /// Soft delete Settings of a vault
  final pulumi.Input<SoftDeleteSettingsResponse?>? softDeleteSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immutabilitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            ImmutabilitySettingsResponse,
            Map<String, dynamic>
          >(immutabilitySettings, (value) => value.toMap()),
      'multiUserAuthorization': multiUserAuthorization,
      'softDeleteSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SoftDeleteSettingsResponse,
            Map<String, dynamic>
          >(softDeleteSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immutabilitySettings: pulumi.decodeOptionalObjectInput(
        map['immutabilitySettings'],
        ImmutabilitySettingsResponse.fromMap,
      ),
      multiUserAuthorization: pulumi.decodeInput(
        map['multiUserAuthorization'],
        pulumi.decodeString,
      ),
      softDeleteSettings: pulumi.decodeOptionalObjectInput(
        map['softDeleteSettings'],
        SoftDeleteSettingsResponse.fromMap,
      ),
    );
  }
}
