// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_kubernetes_version_args_doc}
/// Arguments for getKubernetesVersion.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_kubernetes_version_args_doc}
class const GetKubernetesVersionArgs({
  /// The name of the Kubernetes version resource.
  required final pulumi.Input<String> kubernetesVersionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesVersionName': kubernetesVersionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesVersionName: pulumi.decodeInput(
        map['kubernetesVersionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
