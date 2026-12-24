// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcontainerservice_list_provisioned_cluster_instance_admin_kubeconfig_args_doc}
/// Arguments for listProvisionedClusterInstanceAdminKubeconfig.
/// {@endtemplate}
/// {@macro pulumi_hybridcontainerservice_list_provisioned_cluster_instance_admin_kubeconfig_args_doc}
class const ListProvisionedClusterInstanceAdminKubeconfigArgs({
  /// The fully qualified Azure Resource Manager identifier of the connected cluster resource.
  required final pulumi.Input<String> connectedClusterResourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedClusterResourceUri': connectedClusterResourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedClusterResourceUri: pulumi.decodeInput(
        map['connectedClusterResourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
