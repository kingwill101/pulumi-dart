// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_get_attached_database_configuration_args_doc}
/// Arguments for getAttachedDatabaseConfiguration.
/// {@endtemplate}
/// {@macro pulumi_kusto_get_attached_database_configuration_args_doc}
class const GetAttachedDatabaseConfigurationArgs({
  /// The name of the attached database configuration.
  required final pulumi.Input<String> attachedDatabaseConfigurationName,

  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseConfigurationName': attachedDatabaseConfigurationName,
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseConfigurationName: pulumi.decodeInput(
        map['attachedDatabaseConfigurationName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
