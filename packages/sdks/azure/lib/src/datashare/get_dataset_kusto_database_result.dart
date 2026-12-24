// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatasetKustoDatabase.
class const GetDatasetKustoDatabaseResult({
  /// The name of the Data Share Dataset.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location of the Kusto Cluster.
  final String? kustoClusterLocation,

  /// The resource ID of the Kusto Cluster Database to be shared with the receiver.
  final String? kustoDatabaseId,
  final String? name,
  final String? shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'kustoClusterLocation': ?kustoClusterLocation,
      'kustoDatabaseId': ?kustoDatabaseId,
      'name': ?name,
      'shareId': ?shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kustoClusterLocation: pulumi.decodeOptional(
        map['kustoClusterLocation'],
        pulumi.decodeString,
      ),
      kustoDatabaseId: pulumi.decodeOptional(
        map['kustoDatabaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
    );
  }
}
