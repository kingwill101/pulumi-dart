// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_level_sharing_properties.dart';

/// {@template pulumi_datashare_kusto_table_data_set_args_doc}
/// The set of arguments for KustoTableDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_kusto_table_data_set_args_doc}
class const KustoTableDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// Kind of data set.
  /// Expected value is 'KustoTable'.
  required final pulumi.Input<String> kind,

  /// Resource id of the kusto database.
  required final pulumi.Input<String> kustoDatabaseResourceId,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to add the data set to.
  required final pulumi.Input<String> shareName,

  /// Table level sharing properties for kusto database
  required final pulumi.Input<TableLevelSharingProperties>
  tableLevelSharingProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetName': ?dataSetName,
      'kind': kind,
      'kustoDatabaseResourceId': kustoDatabaseResourceId,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'tableLevelSharingProperties':
          pulumi.Input.mapInputValue<
            TableLevelSharingProperties,
            Map<String, dynamic>
          >(tableLevelSharingProperties, (value) => value.toMap()),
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
      tableLevelSharingProperties: pulumi.decodeObjectInput(
        map['tableLevelSharingProperties'],
        TableLevelSharingProperties.fromMap,
      ),
    );
  }
}
