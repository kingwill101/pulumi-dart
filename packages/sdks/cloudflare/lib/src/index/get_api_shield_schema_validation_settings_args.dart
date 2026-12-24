// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_shield_schema_validation_settings_get_api_shield_schema_validation_settings_args_doc}
/// Arguments for getApiShieldSchemaValidationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_schema_validation_settings_get_api_shield_schema_validation_settings_args_doc}
class const GetApiShieldSchemaValidationSettingsArgs({
  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
