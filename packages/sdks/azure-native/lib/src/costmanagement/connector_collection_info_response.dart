// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_collection_error_info_response.dart';

/// Collection and ingestion information
class const ConnectorCollectionInfoResponse({
  /// Error information of last collection
  final pulumi.Input<ConnectorCollectionErrorInfoResponse?>? error,

  /// Last time the data acquisition process initiated connecting to the external provider
  required final pulumi.Input<String> lastChecked,

  /// Last time the external data was updated into Azure
  required final pulumi.Input<String> lastUpdated,

  /// Source timestamp of external data currently available in Azure (eg AWS last processed CUR file timestamp)
  required final pulumi.Input<String> sourceLastUpdated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorCollectionErrorInfoResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'lastChecked': lastChecked,
      'lastUpdated': lastUpdated,
      'sourceLastUpdated': sourceLastUpdated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ConnectorCollectionErrorInfoResponse.fromMap,
      ),
      lastChecked: pulumi.decodeInput(map['lastChecked'], pulumi.decodeString),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      sourceLastUpdated: pulumi.decodeInput(
        map['sourceLastUpdated'],
        pulumi.decodeString,
      ),
    );
  }
}
