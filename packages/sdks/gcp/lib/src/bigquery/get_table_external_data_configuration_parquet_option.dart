// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableExternalDataConfigurationParquetOption({
  /// Indicates whether to use schema inference specifically for Parquet LIST logical type.
  required final pulumi.Input<bool> enableListInference,

  /// Indicates whether to infer Parquet ENUM logical type as STRING instead of BYTES by default.
  required final pulumi.Input<bool> enumAsString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableListInference': enableListInference,
      'enumAsString': enumAsString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableListInference: pulumi.decodeInput(
        map['enableListInference'],
        pulumi.decodeBool,
      ),
      enumAsString: pulumi.decodeInput(map['enumAsString'], pulumi.decodeBool),
    );
  }
}
