// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FluxConfigurationKustomization({
  /// Specifies other kustomizations that this kustomization depends on. This kustomization will not reconcile until all dependencies have completed their reconciliation.
  final pulumi.Input<List<String>?>? dependsOns,

  /// Whether garbage collections of Kubernetes objects created by this kustomization is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? garbageCollectionEnabled,

  /// Specifies the name of the kustomization.
  required final pulumi.Input<String> name,

  /// Specifies the path in the source reference to reconcile on the cluster.
  final pulumi.Input<String?>? path,

  /// Whether re-creating Kubernetes resources on the cluster is enabled when patching fails due to an immutable field change. Defaults to `false`.
  final pulumi.Input<bool?>? recreatingEnabled,

  /// The interval at which to re-reconcile the kustomization on the cluster in the event of failure on reconciliation. Defaults to `600`.
  final pulumi.Input<int?>? retryIntervalInSeconds,

  /// The interval at which to re-reconcile the kustomization on the cluster. Defaults to `600`.
  final pulumi.Input<int?>? syncIntervalInSeconds,

  /// The maximum time to attempt to reconcile the kustomization on the cluster. Defaults to `600`.
  final pulumi.Input<int?>? timeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOns': ?dependsOns,
      'garbageCollectionEnabled': ?garbageCollectionEnabled,
      'name': name,
      'path': ?path,
      'recreatingEnabled': ?recreatingEnabled,
      'retryIntervalInSeconds': ?retryIntervalInSeconds,
      'syncIntervalInSeconds': ?syncIntervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOns: pulumi.decodeOptionalInput(
        map['dependsOns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      garbageCollectionEnabled: pulumi.decodeOptionalInput(
        map['garbageCollectionEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      recreatingEnabled: pulumi.decodeOptionalInput(
        map['recreatingEnabled'],
        pulumi.decodeBool,
      ),
      retryIntervalInSeconds: pulumi.decodeOptionalInput(
        map['retryIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      syncIntervalInSeconds: pulumi.decodeOptionalInput(
        map['syncIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
