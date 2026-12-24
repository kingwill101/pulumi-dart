// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetDataSetUsageConfiguration({
  /// Whether to prevent a child dataset of a direct query from using this dataset as a source.
  final pulumi.Input<bool?>? disableUseAsDirectQuerySource,

  /// Whether to prevent a child dataset that's stored in QuickSight from using this dataset as a source.
  final pulumi.Input<bool?>? disableUseAsImportedSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableUseAsDirectQuerySource': ?disableUseAsDirectQuerySource,
      'disableUseAsImportedSource': ?disableUseAsImportedSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableUseAsDirectQuerySource: pulumi.decodeOptionalInput(
        map['disableUseAsDirectQuerySource'],
        pulumi.decodeBool,
      ),
      disableUseAsImportedSource: pulumi.decodeOptionalInput(
        map['disableUseAsImportedSource'],
        pulumi.decodeBool,
      ),
    );
  }
}
