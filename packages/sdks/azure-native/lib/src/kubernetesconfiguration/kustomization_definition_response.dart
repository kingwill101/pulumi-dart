// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'post_build_definition_response.dart';

/// The Kustomization defining how to reconcile the artifact pulled by the source type on the cluster.
class KustomizationDefinitionResponse {
  /// Specifies other Kustomizations that this Kustomization depends on. This Kustomization will not reconcile until all dependencies have completed their reconciliation.
  final pulumi.Input<List<String>?>? dependsOn;

  /// Enable/disable re-creating Kubernetes resources on the cluster when patching fails due to an immutable field change.
  final pulumi.Input<bool?>? force;

  /// Name of the Kustomization, matching the key in the Kustomizations object map.
  final pulumi.Input<String> name;

  /// The path in the source reference to reconcile on the cluster.
  final pulumi.Input<String?>? path;

  /// Used for variable substitution for this Kustomization after kustomize build.
  final pulumi.Input<PostBuildDefinitionResponse?>? postBuild;

  /// Enable/disable garbage collections of Kubernetes objects created by this Kustomization.
  final pulumi.Input<bool?>? prune;

  /// The interval at which to re-reconcile the Kustomization on the cluster in the event of failure on reconciliation.
  final pulumi.Input<double?>? retryIntervalInSeconds;

  /// The interval at which to re-reconcile the Kustomization on the cluster.
  final pulumi.Input<double?>? syncIntervalInSeconds;

  /// The maximum time to attempt to reconcile the Kustomization on the cluster.
  final pulumi.Input<double?>? timeoutInSeconds;

  /// Enable/disable health check for all Kubernetes objects created by this Kustomization.
  final pulumi.Input<bool?>? wait;

  /// Creates a new [KustomizationDefinitionResponse].
  /// [dependsOn] Specifies other Kustomizations that this Kustomization depends on. This Kustomization will not reconcile until all dependencies have completed their reconciliation.
  /// [force] Enable/disable re-creating Kubernetes resources on the cluster when patching fails due to an immutable field change.
  /// [name] Name of the Kustomization, matching the key in the Kustomizations object map.
  /// [path] The path in the source reference to reconcile on the cluster.
  /// [postBuild] Used for variable substitution for this Kustomization after kustomize build.
  /// [prune] Enable/disable garbage collections of Kubernetes objects created by this Kustomization.
  /// [retryIntervalInSeconds] The interval at which to re-reconcile the Kustomization on the cluster in the event of failure on reconciliation.
  /// [syncIntervalInSeconds] The interval at which to re-reconcile the Kustomization on the cluster.
  /// [timeoutInSeconds] The maximum time to attempt to reconcile the Kustomization on the cluster.
  /// [wait] Enable/disable health check for all Kubernetes objects created by this Kustomization.
  new({
    this.dependsOn,
    pulumi.Input<bool?>? force,
    required this.name,
    pulumi.Input<String?>? path,
    this.postBuild,
    pulumi.Input<bool?>? prune,
    this.retryIntervalInSeconds,
    pulumi.Input<double?>? syncIntervalInSeconds,
    pulumi.Input<double?>? timeoutInSeconds,
    pulumi.Input<bool?>? wait,
  }) : force = force ?? pulumi.Input.fromValue(false),
       path = path ?? pulumi.Input.fromValue(''),
       prune = prune ?? pulumi.Input.fromValue(false),
       syncIntervalInSeconds =
           syncIntervalInSeconds ?? pulumi.Input.fromValue(600),
       timeoutInSeconds = timeoutInSeconds ?? pulumi.Input.fromValue(600),
       wait = wait ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOn': ?dependsOn,
      'force': ?force,
      'name': name,
      'path': ?path,
      'postBuild':
          ?pulumi.Input.mapOptionalInputValue<
            PostBuildDefinitionResponse,
            Map<String, dynamic>
          >(postBuild, (value) => value.toMap()),
      'prune': ?prune,
      'retryIntervalInSeconds': ?retryIntervalInSeconds,
      'syncIntervalInSeconds': ?syncIntervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
      'wait': ?wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      postBuild: pulumi.decodeOptionalObjectInput(
        map['postBuild'],
        PostBuildDefinitionResponse.fromMap,
      ),
      prune: pulumi.decodeOptionalInput(map['prune'], pulumi.decodeBool),
      retryIntervalInSeconds: pulumi.decodeOptionalInput(
        map['retryIntervalInSeconds'],
        pulumi.decodeNumber,
      ),
      syncIntervalInSeconds: pulumi.decodeOptionalInput(
        map['syncIntervalInSeconds'],
        pulumi.decodeNumber,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeNumber,
      ),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeBool),
    );
  }
}
