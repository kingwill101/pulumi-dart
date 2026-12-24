// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_list_managed_cluster_monitoring_user_credentials_args_doc}
/// Arguments for listManagedClusterMonitoringUserCredentials.
/// {@endtemplate}
/// {@macro pulumi_containerservice_list_managed_cluster_monitoring_user_credentials_args_doc}
class const ListManagedClusterMonitoringUserCredentialsArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// server fqdn type for credentials to be returned
  final pulumi.Input<String?>? serverFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'serverFqdn': ?serverFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      serverFqdn: pulumi.decodeOptionalInput(
        map['serverFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
