// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_kusto_database_data_set_args_doc}
/// The set of arguments for KustoDatabaseDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_kusto_database_data_set_args_doc}
class const KustoDatabaseDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// Kind of data set.
  /// Expected value is 'KustoDatabase'.
  required final pulumi.Input<String> kind,

  /// Resource id of the kusto database.
  required final pulumi.Input<String> kustoDatabaseResourceId,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to add the data set to.
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetName': ?dataSetName,
      'kind': kind,
      'kustoDatabaseResourceId': kustoDatabaseResourceId,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetName: pulumi.decodeOptionalInput(
        map['dataSetName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      kustoDatabaseResourceId: pulumi.decodeInput(
        map['kustoDatabaseResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
