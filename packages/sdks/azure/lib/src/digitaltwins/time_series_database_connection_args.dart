// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_digitaltwins_time_series_database_connection_time_series_database_connection_args_doc}
/// The set of arguments for TimeSeriesDatabaseConnection.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_time_series_database_connection_time_series_database_connection_args_doc}
class const TimeSeriesDatabaseConnectionArgs({
  /// The ID of the Digital Twins. Changing this forces a new resource to be created.
  required final pulumi.Input<String> digitalTwinsId,

  /// Name of the Event Hub Consumer Group. Changing this forces a new resource to be created. Defaults to `$Default`.
  final pulumi.Input<String?>? eventhubConsumerGroupName,

  /// Name of the Event Hub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubName,

  /// URI of the Event Hub Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubNamespaceEndpointUri,

  /// The ID of the Event Hub Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubNamespaceId,

  /// The ID of the Kusto Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> kustoClusterId,

  /// URI of the Kusto Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> kustoClusterUri,

  /// Name of the Kusto Database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> kustoDatabaseName,

  /// Name of the Kusto Table. Defaults to `AdtPropertyEvents`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? kustoTableName,

  /// The name which should be used for this Digital Twins Time Series Database Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digitalTwinsId': digitalTwinsId,
      'eventhubConsumerGroupName': ?eventhubConsumerGroupName,
      'eventhubName': eventhubName,
      'eventhubNamespaceEndpointUri': eventhubNamespaceEndpointUri,
      'eventhubNamespaceId': eventhubNamespaceId,
      'kustoClusterId': kustoClusterId,
      'kustoClusterUri': kustoClusterUri,
      'kustoDatabaseName': kustoDatabaseName,
      'kustoTableName': ?kustoTableName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digitalTwinsId: pulumi.decodeInput(
        map['digitalTwinsId'],
        pulumi.decodeString,
      ),
      eventhubConsumerGroupName: pulumi.decodeOptionalInput(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      eventhubName: pulumi.decodeInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      eventhubNamespaceEndpointUri: pulumi.decodeInput(
        map['eventhubNamespaceEndpointUri'],
        pulumi.decodeString,
      ),
      eventhubNamespaceId: pulumi.decodeInput(
        map['eventhubNamespaceId'],
        pulumi.decodeString,
      ),
      kustoClusterId: pulumi.decodeInput(
        map['kustoClusterId'],
        pulumi.decodeString,
      ),
      kustoClusterUri: pulumi.decodeInput(
        map['kustoClusterUri'],
        pulumi.decodeString,
      ),
      kustoDatabaseName: pulumi.decodeInput(
        map['kustoDatabaseName'],
        pulumi.decodeString,
      ),
      kustoTableName: pulumi.decodeOptionalInput(
        map['kustoTableName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
