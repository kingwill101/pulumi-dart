// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_dataset_kusto_database_dataset_kusto_database_args_doc}
/// The set of arguments for DatasetKustoDatabase.
/// {@endtemplate}
/// {@macro pulumi_datashare_dataset_kusto_database_dataset_kusto_database_args_doc}
class const DatasetKustoDatabaseArgs({
  /// The resource ID of the Kusto Cluster Database to be shared with the receiver. Changing this forces a new Data Share Kusto Database Dataset to be created.
  required final pulumi.Input<String> kustoDatabaseId,

  /// The name which should be used for this Data Share Kusto Database Dataset. Changing this forces a new Data Share Kusto Database Dataset to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Data Share where this Data Share Kusto Database Dataset should be created. Changing this forces a new Data Share Kusto Database Dataset to be created.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kustoDatabaseId': kustoDatabaseId,
      'name': ?name,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kustoDatabaseId: pulumi.decodeInput(
        map['kustoDatabaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
