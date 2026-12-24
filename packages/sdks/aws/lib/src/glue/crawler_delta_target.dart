// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerDeltaTarget({
  /// Name of the connection to use to connect to the Delta table target.
  final pulumi.Input<String?>? connectionName,

  /// Whether the crawler will create native tables, to allow integration with query engines that support querying of the Delta transaction log directly.
  final pulumi.Input<bool?>? createNativeDeltaTable,

  /// List of the Amazon S3 paths to the Delta tables.
  required final pulumi.Input<List<String>> deltaTables,

  /// Whether to write the manifest files to the Delta table path.
  required final pulumi.Input<bool> writeManifest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'createNativeDeltaTable': ?createNativeDeltaTable,
      'deltaTables': deltaTables,
      'writeManifest': writeManifest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      createNativeDeltaTable: pulumi.decodeOptionalInput(
        map['createNativeDeltaTable'],
        pulumi.decodeBool,
      ),
      deltaTables: pulumi.decodeInput(
        map['deltaTables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      writeManifest: pulumi.decodeInput(
        map['writeManifest'],
        pulumi.decodeBool,
      ),
    );
  }
}
