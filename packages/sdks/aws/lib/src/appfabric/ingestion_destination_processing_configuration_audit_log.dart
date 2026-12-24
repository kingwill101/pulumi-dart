// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IngestionDestinationProcessingConfigurationAuditLog({
  /// Format in which the audit logs need to be formatted. Valid values: `json`, `parquet`.
  required final pulumi.Input<String> format,

  /// Event schema in which the audit logs need to be formatted. Valid values: `ocsf`, `raw`.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'format': format, 'schema': schema};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
