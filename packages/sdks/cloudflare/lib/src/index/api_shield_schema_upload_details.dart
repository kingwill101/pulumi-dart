// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_schema_upload_details_warning.dart';

class const ApiShieldSchemaUploadDetails({
  /// Diagnostic warning events that occurred during processing. These events are non-critical errors found within the schema.
  final pulumi.Input<List<ApiShieldSchemaUploadDetailsWarning>?>? warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'warnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiShieldSchemaUploadDetailsWarning>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  ApiShieldSchemaUploadDetailsWarning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      warnings: pulumi.decodeOptionalInput(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiShieldSchemaUploadDetailsWarning.fromMap,
        ),
      ),
    );
  }
}
