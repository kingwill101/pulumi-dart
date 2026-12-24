// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_extension_identity.dart';

/// Input properties used for looking up and filtering ClusterExtension resources.
class const ClusterExtensionState({
  /// Specifies the Cluster ID. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? clusterId,

  /// Configuration settings that are sensitive, as name-value pairs for configuring this extension.
  final pulumi.Input<Map<String, String>?>? configurationProtectedSettings,

  /// Configuration settings, as name-value pairs for configuring this extension.
  final pulumi.Input<Map<String, String>?>? configurationSettings,

  /// The current version of the extension.
  final pulumi.Input<String?>? currentVersion,

  /// Specifies the type of extension. It must be one of the extension types registered with Microsoft.KubernetesConfiguration by the Extension publisher. For more information, please refer to [Available Extensions for Arc-enabled Kubernetes clusters](https://learn.microsoft.com/en-us/azure/azure-arc/kubernetes/extensions-release). Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? extensionType,

  /// An `identity` block as defined below. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<ClusterExtensionIdentity?>? identity,

  /// Specifies the name which should be used for this Arc Kubernetes Cluster Extension. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? name,

  /// Namespace where the extension release must be placed for a cluster scoped extension. If this namespace does not exist, it will be created. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? releaseNamespace,

  /// The release train used by this extension. Possible values include but are not limited to `Stable`, `Preview`. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? releaseTrain,

  /// Namespace where the extension will be created for a namespace scoped extension. If this namespace does not exist, it will be created. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? targetNamespace,

  /// User-specified version that the extension should pin to. If it is not set, Azure will use the latest version and auto upgrade it. Changing this forces a new Arc Kubernetes Cluster Extension to be created.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'configurationProtectedSettings': ?configurationProtectedSettings,
      'configurationSettings': ?configurationSettings,
      'currentVersion': ?currentVersion,
      'extensionType': ?extensionType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterExtensionIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': ?name,
      'releaseNamespace': ?releaseNamespace,
      'releaseTrain': ?releaseTrain,
      'targetNamespace': ?targetNamespace,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      configurationProtectedSettings: pulumi.decodeOptionalInput(
        map['configurationProtectedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      configurationSettings: pulumi.decodeOptionalInput(
        map['configurationSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      currentVersion: pulumi.decodeOptionalInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      extensionType: pulumi.decodeOptionalInput(
        map['extensionType'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ClusterExtensionIdentity.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
