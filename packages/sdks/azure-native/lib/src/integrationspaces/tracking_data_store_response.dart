// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of tracking data store.
class const TrackingDataStoreResponse({
  /// The data store ingestion URI.
  final pulumi.Input<String?>? dataStoreIngestionUri,

  /// The data store resource id.
  final pulumi.Input<String?>? dataStoreResourceId,

  /// The data store URI.
  final pulumi.Input<String?>? dataStoreUri,

  /// The database name.
  final pulumi.Input<String?>? databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreIngestionUri': ?dataStoreIngestionUri,
      'dataStoreResourceId': ?dataStoreResourceId,
      'dataStoreUri': ?dataStoreUri,
      'databaseName': ?databaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreIngestionUri: pulumi.decodeOptionalInput(
        map['dataStoreIngestionUri'],
        pulumi.decodeString,
      ),
      dataStoreResourceId: pulumi.decodeOptionalInput(
        map['dataStoreResourceId'],
        pulumi.decodeString,
      ),
      dataStoreUri: pulumi.decodeOptionalInput(
        map['dataStoreUri'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
