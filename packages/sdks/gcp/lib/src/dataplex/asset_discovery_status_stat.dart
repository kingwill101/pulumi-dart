// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetDiscoveryStatusStat({
  /// The count of data items within the referenced resource.
  final pulumi.Input<int?>? dataItems,

  /// The number of stored data bytes within the referenced resource.
  final pulumi.Input<int?>? dataSize,

  /// The count of fileset entities within the referenced resource.
  final pulumi.Input<int?>? filesets,

  /// The count of table entities within the referenced resource.
  final pulumi.Input<int?>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataItems': ?dataItems,
      'dataSize': ?dataSize,
      'filesets': ?filesets,
      'tables': ?tables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataItems: pulumi.decodeOptionalInput(map['dataItems'], pulumi.decodeInt),
      dataSize: pulumi.decodeOptionalInput(map['dataSize'], pulumi.decodeInt),
      filesets: pulumi.decodeOptionalInput(map['filesets'], pulumi.decodeInt),
      tables: pulumi.decodeOptionalInput(map['tables'], pulumi.decodeInt),
    );
  }
}
