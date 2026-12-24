// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_shield_operation_schema_validation_settings_get_api_shield_operation_schema_validation_settings_args_doc}
/// Arguments for getApiShieldOperationSchemaValidationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_operation_schema_validation_settings_get_api_shield_operation_schema_validation_settings_args_doc}
class const GetApiShieldOperationSchemaValidationSettingsArgs({
  required final pulumi.Input<String> operationId,
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operationId': operationId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
