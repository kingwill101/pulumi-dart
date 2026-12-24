// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_schema_validation_operation_settings_list_get_schema_validation_operation_settings_list_args_doc}
/// Arguments for getSchemaValidationOperationSettingsList.
/// {@endtemplate}
/// {@macro pulumi_index_get_schema_validation_operation_settings_list_get_schema_validation_operation_settings_list_args_doc}
class const GetSchemaValidationOperationSettingsListArgs({
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxItems': ?maxItems, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
