// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetRefreshPropertiesRefreshConfigurationIncrementalRefreshLookbackWindow({
  /// Name of the lookback window column.
  required final pulumi.Input<String> columnName,

  /// Lookback window column size.
  required final pulumi.Input<int> size,

  /// Size unit that is used for the lookback window column. Valid values for this structure are `HOUR`, `DAY`, and `WEEK`.
  required final pulumi.Input<String> sizeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'size': size,
      'sizeUnit': sizeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      sizeUnit: pulumi.decodeInput(map['sizeUnit'], pulumi.decodeString),
    );
  }
}
