// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotToolDataStoreToolEngineSourceDataStoreSourceDataStoreConnectorConfig({
  /// (Output)
  /// Resource name of the collection the data store belongs to.
  final pulumi.Input<String?>? collection,

  /// (Output)
  /// Display name of the collection the data store belongs to.
  final pulumi.Input<String?>? collectionDisplayName,

  /// (Output)
  /// The name of the data source.
  /// Example: `salesforce`, `jira`, `confluence`, `bigquery`.
  final pulumi.Input<String?>? dataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': ?collection,
      'collectionDisplayName': ?collectionDisplayName,
      'dataSource': ?dataSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeOptionalInput(
        map['collection'],
        pulumi.decodeString,
      ),
      collectionDisplayName: pulumi.decodeOptionalInput(
        map['collectionDisplayName'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
    );
  }
}
