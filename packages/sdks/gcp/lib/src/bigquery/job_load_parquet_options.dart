// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobLoadParquetOptions({
  /// If sourceFormat is set to PARQUET, indicates whether to use schema inference specifically for Parquet LIST logical type.
  final pulumi.Input<bool?>? enableListInference,

  /// If sourceFormat is set to PARQUET, indicates whether to infer Parquet ENUM logical type as STRING instead of BYTES by default.
  final pulumi.Input<bool?>? enumAsString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableListInference': ?enableListInference,
      'enumAsString': ?enumAsString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableListInference: pulumi.decodeOptionalInput(
        map['enableListInference'],
        pulumi.decodeBool,
      ),
      enumAsString: pulumi.decodeOptionalInput(
        map['enumAsString'],
        pulumi.decodeBool,
      ),
    );
  }
}
