// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a data store.
class const DatastoreResponse({
  /// The Azure resource ID of an Azure Data Explorer cluster.
  final pulumi.Input<String?>? adxClusterResourceId,

  /// The Kusto cluster display name.
  final pulumi.Input<String?>? kustoClusterDisplayName,

  /// The Kusto cluster URI.
  required final pulumi.Input<String> kustoClusterUri,

  /// The Kusto data ingestion URI.
  required final pulumi.Input<String> kustoDataIngestionUri,

  /// The name of a Kusto database.
  required final pulumi.Input<String> kustoDatabaseName,

  /// The Kusto management URL.
  required final pulumi.Input<String> kustoManagementUrl,

  /// The type of a Kusto offering.
  required final pulumi.Input<String> kustoOfferingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adxClusterResourceId': ?adxClusterResourceId,
      'kustoClusterDisplayName': ?kustoClusterDisplayName,
      'kustoClusterUri': kustoClusterUri,
      'kustoDataIngestionUri': kustoDataIngestionUri,
      'kustoDatabaseName': kustoDatabaseName,
      'kustoManagementUrl': kustoManagementUrl,
      'kustoOfferingType': kustoOfferingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adxClusterResourceId: pulumi.decodeOptionalInput(
        map['adxClusterResourceId'],
        pulumi.decodeString,
      ),
      kustoClusterDisplayName: pulumi.decodeOptionalInput(
        map['kustoClusterDisplayName'],
        pulumi.decodeString,
      ),
      kustoClusterUri: pulumi.decodeInput(
        map['kustoClusterUri'],
        pulumi.decodeString,
      ),
      kustoDataIngestionUri: pulumi.decodeInput(
        map['kustoDataIngestionUri'],
        pulumi.decodeString,
      ),
      kustoDatabaseName: pulumi.decodeInput(
        map['kustoDatabaseName'],
        pulumi.decodeString,
      ),
      kustoManagementUrl: pulumi.decodeInput(
        map['kustoManagementUrl'],
        pulumi.decodeString,
      ),
      kustoOfferingType: pulumi.decodeInput(
        map['kustoOfferingType'],
        pulumi.decodeString,
      ),
    );
  }
}
