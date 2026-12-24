// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_dataset_kusto_database_get_dataset_kusto_database_args_doc}
/// Arguments for getDatasetKustoDatabase.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_dataset_kusto_database_get_dataset_kusto_database_args_doc}
class const GetDatasetKustoDatabaseArgs({
  /// The name of this Data Share Kusto Database Dataset.
  required final pulumi.Input<String> name,

  /// The resource ID of the Data Share where this Data Share Kusto Database Dataset should be created.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'shareId': shareId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
