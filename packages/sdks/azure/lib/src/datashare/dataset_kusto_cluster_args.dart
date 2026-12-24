// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_dataset_kusto_cluster_dataset_kusto_cluster_args_doc}
/// The set of arguments for DatasetKustoCluster.
/// {@endtemplate}
/// {@macro pulumi_datashare_dataset_kusto_cluster_dataset_kusto_cluster_args_doc}
class const DatasetKustoClusterArgs({
  /// The resource ID of the Kusto Cluster to be shared with the receiver. Changing this forces a new Data Share Kusto Cluster Dataset to be created.
  required final pulumi.Input<String> kustoClusterId,

  /// The name which should be used for this Data Share Kusto Cluster Dataset. Changing this forces a new Data Share Kusto Cluster Dataset to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Data Share where this Data Share Kusto Cluster Dataset should be created. Changing this forces a new Data Share Kusto Cluster Dataset to be created.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kustoClusterId': kustoClusterId,
      'name': ?name,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kustoClusterId: pulumi.decodeInput(
        map['kustoClusterId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
