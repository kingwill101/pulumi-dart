// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableOptimizerConfigurationCompactionConfigurationIcebergConfiguration({
  /// Minimum number of deletes that must be present in a data file to make it eligible for compaction. Defaults to `1`.
  final pulumi.Input<int?>? deleteFileThreshold,

  /// Minimum number of data files that must be present in a partition before compaction will actually compact files. Defaults to `100`.
  final pulumi.Input<int?>? minInputFiles,

  /// Strategy to use for compaction. Valid values are `binpack`, `sort` and `z-order` Defaults to `binpack`.
  final pulumi.Input<String?>? strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteFileThreshold': ?deleteFileThreshold,
      'minInputFiles': ?minInputFiles,
      'strategy': ?strategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteFileThreshold: pulumi.decodeOptionalInput(
        map['deleteFileThreshold'],
        pulumi.decodeInt,
      ),
      minInputFiles: pulumi.decodeOptionalInput(
        map['minInputFiles'],
        pulumi.decodeInt,
      ),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
    );
  }
}
