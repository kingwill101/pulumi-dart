// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_extension_plan.dart';

/// {@template pulumi_containerservice_kubernetes_cluster_extension_kubernetes_cluster_extension_args_doc}
/// The set of arguments for KubernetesClusterExtension.
/// {@endtemplate}
/// {@macro pulumi_containerservice_kubernetes_cluster_extension_kubernetes_cluster_extension_args_doc}
class const KubernetesClusterExtensionArgs({
  /// Specifies the Cluster ID. Changing this forces a new Kubernetes Cluster Extension to be created.
  required final pulumi.Input<String> clusterId,

  /// Configuration settings that are sensitive, as name-value pairs for configuring this extension.
  final pulumi.Input<Map<String, String>?>? configurationProtectedSettings,

  /// Configuration settings, as name-value pairs for configuring this extension.
  final pulumi.Input<Map<String, String>?>? configurationSettings,

  /// Specifies the type of extension. It must be one of the extension types registered with Microsoft.KubernetesConfiguration by the Extension publisher. For more information, please refer to [Available Extensions for AKS](https://learn.microsoft.com/en-us/azure/aks/cluster-extensions?tabs=azure-cli#currently-available-extensions). Changing this forces a new Kubernetes Cluster Extension to be created.
  required final pulumi.Input<String> extensionType,

  /// Specifies the name which should be used for this Kubernetes Cluster Extension. Changing this forces a new Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? name,

  /// A `plan` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<KubernetesClusterExtensionPlan?>? plan,

  /// Namespace where the extension release must be placed for a cluster scoped extension. If this namespace does not exist, it will be created. Changing this forces a new Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? releaseNamespace,

  /// The release train used by this extension. Possible values include but are not limited to `Stable`, `Preview`. Changing this forces a new Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? releaseTrain,

  /// Namespace where the extension will be created for a namespace scoped extension. If this namespace does not exist, it will be created. Changing this forces a new Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? targetNamespace,

  /// User-specified version that the extension should pin to. If it is not set, Azure will use the latest version and auto upgrade it. Changing this forces a new Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'configurationProtectedSettings': ?configurationProtectedSettings,
      'configurationSettings': ?configurationSettings,
      'extensionType': extensionType,
      'name': ?name,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterExtensionPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'releaseNamespace': ?releaseNamespace,
      'releaseTrain': ?releaseTrain,
      'targetNamespace': ?targetNamespace,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      configurationProtectedSettings: pulumi.decodeOptionalInput(
        map['configurationProtectedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      configurationSettings: pulumi.decodeOptionalInput(
        map['configurationSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      extensionType: pulumi.decodeInput(
        map['extensionType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        KubernetesClusterExtensionPlan.fromMap,
      ),
      releaseNamespace: pulumi.decodeOptionalInput(
        map['releaseNamespace'],
        pulumi.decodeString,
      ),
      releaseTrain: pulumi.decodeOptionalInput(
        map['releaseTrain'],
        pulumi.decodeString,
      ),
      targetNamespace: pulumi.decodeOptionalInput(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
