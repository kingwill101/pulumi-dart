// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatasetKustoDatabase resources.
class const DatasetKustoDatabaseState({
  /// The name of the Data Share Dataset.
  final pulumi.Input<String?>? displayName,

  /// The location of the Kusto Cluster.
  final pulumi.Input<String?>? kustoClusterLocation,

  /// The resource ID of the Kusto Cluster Database to be shared with the receiver. Changing this forces a new Data Share Kusto Database Dataset to be created.
  final pulumi.Input<String?>? kustoDatabaseId,

  /// The name which should be used for this Data Share Kusto Database Dataset. Changing this forces a new Data Share Kusto Database Dataset to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Data Share where this Data Share Kusto Database Dataset should be created. Changing this forces a new Data Share Kusto Database Dataset to be created.
  final pulumi.Input<String?>? shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'kustoClusterLocation': ?kustoClusterLocation,
      'kustoDatabaseId': ?kustoDatabaseId,
      'name': ?name,
      'shareId': ?shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kustoClusterLocation: pulumi.decodeOptionalInput(
        map['kustoClusterLocation'],
        pulumi.decodeString,
      ),
      kustoDatabaseId: pulumi.decodeOptionalInput(
        map['kustoDatabaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
    );
  }
}
