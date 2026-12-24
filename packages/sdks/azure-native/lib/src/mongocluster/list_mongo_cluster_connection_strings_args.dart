// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mongocluster_list_mongo_cluster_connection_strings_args_doc}
/// Arguments for listMongoClusterConnectionStrings.
/// {@endtemplate}
/// {@macro pulumi_mongocluster_list_mongo_cluster_connection_strings_args_doc}
class const ListMongoClusterConnectionStringsArgs({
  /// The name of the mongo cluster.
  required final pulumi.Input<String> mongoClusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mongoClusterName': mongoClusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mongoClusterName: pulumi.decodeInput(
        map['mongoClusterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
