// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_schema_validation_operation_settings_list_result.dart';

/// Result data returned by getSchemaValidationOperationSettingsList.
class const GetSchemaValidationOperationSettingsListInvokeResult({
  final int? maxItems,
  final List<GetSchemaValidationOperationSettingsListResult>? results,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSchemaValidationOperationSettingsListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSchemaValidationOperationSettingsListResult.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
