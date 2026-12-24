// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_list_managed_cluster_user_credentials_args_doc}
/// Arguments for listManagedClusterUserCredentials.
/// {@endtemplate}
/// {@macro pulumi_containerservice_list_managed_cluster_user_credentials_args_doc}
class const ListManagedClusterUserCredentialsArgs({
  /// Only apply to AAD clusters, specifies the format of returned kubeconfig. Format 'azure' will return azure auth-provider kubeconfig; format 'exec' will return exec format kubeconfig, which requires kubelogin binary in the path.
  final pulumi.Input<String?>? format,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// server fqdn type for credentials to be returned
  final pulumi.Input<String?>? serverFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': ?format,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'serverFqdn': ?serverFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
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
