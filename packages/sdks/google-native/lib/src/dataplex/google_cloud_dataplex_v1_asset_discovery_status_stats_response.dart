// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The aggregated data statistics for the asset reported by discovery.
class const GoogleCloudDataplexV1AssetDiscoveryStatusStatsResponse({
  /// The count of data items within the referenced resource.
  required final pulumi.Input<String> dataItems,

  /// The number of stored data bytes within the referenced resource.
  required final pulumi.Input<String> dataSize,

  /// The count of fileset entities within the referenced resource.
  required final pulumi.Input<String> filesets,

  /// The count of table entities within the referenced resource.
  required final pulumi.Input<String> tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataItems': dataItems,
      'dataSize': dataSize,
      'filesets': filesets,
      'tables': tables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataItems: pulumi.decodeInput(map['dataItems'], pulumi.decodeString),
      dataSize: pulumi.decodeInput(map['dataSize'], pulumi.decodeString),
      filesets: pulumi.decodeInput(map['filesets'], pulumi.decodeString),
      tables: pulumi.decodeInput(map['tables'], pulumi.decodeString),
    );
  }
}
