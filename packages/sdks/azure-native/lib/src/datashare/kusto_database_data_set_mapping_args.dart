// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_kusto_database_data_set_mapping_args_doc}
/// The set of arguments for KustoDatabaseDataSetMapping.
/// {@endtemplate}
/// {@macro pulumi_datashare_kusto_database_data_set_mapping_args_doc}
class const KustoDatabaseDataSetMappingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The id of the source data set.
  required final pulumi.Input<String> dataSetId,

  /// The name of the data set mapping to be created.
  final pulumi.Input<String?>? dataSetMappingName,

  /// Kind of data set mapping.
  /// Expected value is 'KustoDatabase'.
  required final pulumi.Input<String> kind,

  /// Resource id of the sink kusto cluster.
  required final pulumi.Input<String> kustoClusterResourceId,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share subscription which will hold the data set sink.
  required final pulumi.Input<String> shareSubscriptionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetId': dataSetId,
      'dataSetMappingName': ?dataSetMappingName,
      'kind': kind,
      'kustoClusterResourceId': kustoClusterResourceId,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
      dataSetMappingName: pulumi.decodeOptionalInput(
        map['dataSetMappingName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      kustoClusterResourceId: pulumi.decodeInput(
        map['kustoClusterResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
    );
  }
}
