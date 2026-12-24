// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableExternalDataConfigurationAvroOptions({
  /// If is set to true, indicates whether
  /// to interpret logical types as the corresponding BigQuery data type
  /// (for example, TIMESTAMP), instead of using the raw type (for example, INTEGER).
  required final pulumi.Input<bool> useAvroLogicalTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'useAvroLogicalTypes': useAvroLogicalTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useAvroLogicalTypes: pulumi.decodeInput(
        map['useAvroLogicalTypes'],
        pulumi.decodeBool,
      ),
    );
  }
}
