// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../index/helm_release_settings.dart';
import '../index/kube_client_settings.dart';

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// If present and set to true, all resources will be rendered to the directory specified by renderYamlToDirectory on every update, even if the resource has not changed. This is useful for tools like ArgoCD Config Management Plugin that require all manifests to be regenerated on each run. Only valid when renderYamlToDirectory is set.
  final pulumi.Input<bool?>? alwaysRender,

  /// If present, the name of the kubeconfig cluster to use.
  final pulumi.Input<String?>? cluster,

  /// If present, this value will control the provider's replacement behavior. In particular, the provider will _only_ be replaced when `clusterIdentifier` changes; all other changes to provider configuration will be treated as updates.
  ///
  /// Kubernetes does not yet offer an API for cluster identification, so Pulumi uses heuristics to decide when a provider resource should be replaced or updated. These heuristics can sometimes lead to destructive replace operations when an update would be more appropriate, or vice versa.
  ///
  /// Use `clusterIdentifier` for more fine-grained control of the provider resource's lifecycle.
  final pulumi.Input<String?>? clusterIdentifier,

  /// If present, the name of the kubeconfig context to use.
  final pulumi.Input<String?>? context,

  /// If present and set to true, the provider will delete resources associated with an unreachable Kubernetes cluster from Pulumi state
  final pulumi.Input<bool?>? deleteUnreachable,

  /// BETA FEATURE - If present and set to true, allow ConfigMaps to be mutated.
  /// This feature is in developer preview, and is disabled by default.
  ///
  /// This config can be specified in the following ways using this precedence:
  /// 1. This `enableConfigMapMutable` parameter.
  /// 2. The `PULUMI_K8S_ENABLE_CONFIGMAP_MUTABLE` environment variable.
  final pulumi.Input<bool?>? enableConfigMapMutable,

  /// If present and set to true, enable patch force on all Server-Side Apply operations, overriding any field conflicts.
  /// See https://github.com/pulumi/pulumi-kubernetes/issues/2280 for additional details.
  ///
  /// This config can be specified in the following ways using this precedence:
  /// 1. The `pulumi.com/patchForce` annotation on the resource.
  /// 2. This `enablePatchForce` parameter.
  /// 3. The `PULUMI_K8S_ENABLE_PATCH_FORCE` environment variable.
  final pulumi.Input<bool?>? enablePatchForce,

  /// BETA FEATURE - If present and set to true, allow Secrets to be mutated.
  /// This feature is in developer preview, and is disabled by default.
  ///
  /// This config can be specified in the following ways using this precedence:
  /// 1. This `enableSecretMutable` parameter.
  /// 2. The `PULUMI_K8S_ENABLE_SECRET_MUTABLE` environment variable.
  final pulumi.Input<bool?>? enableSecretMutable,

  /// If present and set to false, disable Server-Side Apply mode.
  /// See https://github.com/pulumi/pulumi-kubernetes/issues/2011 for additional details.
  final pulumi.Input<bool?>? enableServerSideApply,

  /// Options to configure the Helm Release resource.
  final pulumi.Input<HelmReleaseSettings?>? helmReleaseSettings,

  /// Options for tuning the Kubernetes client used by a Provider.
  final pulumi.Input<KubeClientSettings?>? kubeClientSettings,

  /// The contents of a kubeconfig file or the path to a kubeconfig file.
  final pulumi.Input<String?>? kubeconfig,

  /// If present, the default namespace to use. This flag is ignored for cluster-scoped resources.
  ///
  /// A namespace can be specified in multiple places, and the precedence is as follows:
  /// 1. `.metadata.namespace` set on the resource.
  /// 2. This `namespace` parameter.
  /// 3. `namespace` set for the active context in the kubeconfig.
  final pulumi.Input<String?>? namespace,

  /// BETA FEATURE - If present, render resource manifests to this directory. In this mode, resources will not
  /// be created on a Kubernetes cluster, but the rendered manifests will be kept in sync with changes
  /// to the Pulumi program. This feature is in developer preview, and is disabled by default.
  ///
  /// Render mode attempts to connect to the cluster identified by your kubeconfig to determine whether
  /// custom resources are namespaced or cluster-scoped. When no cluster is reachable, rendering proceeds
  /// anyway. Affected resources are written without a namespace scope, falling back to kubectl's default
  /// namespace behavior on apply, and a warning naming each unresolved kind is emitted.
  ///
  /// Note that some computed Outputs such as status fields will not be populated
  /// since the resources are not created on a Kubernetes cluster. These Output values will remain undefined,
  /// and may result in an error if they are referenced by other resources. Also note that any secret values
  /// used in these resources will be rendered in plaintext to the resulting YAML.
  final pulumi.Input<String?>? renderYamlToDirectory,

  /// If present and set to true, the provider will skip resources update associated with an unreachable Kubernetes cluster from Pulumi state
  final pulumi.Input<bool?>? skipUpdateUnreachable,

  /// If present and set to true, suppress apiVersion deprecation warnings from the CLI.
  final pulumi.Input<bool?>? suppressDeprecationWarnings,

  /// If present and set to true, suppress unsupported Helm hook warnings from the CLI.
  final pulumi.Input<bool?>? suppressHelmHookWarnings,

  /// If present and set to true, allow Pulumi to create resources that already exist in the cluster by updating them instead of returning an error.
  /// By default, Pulumi will error if a resource already exists in the cluster to prevent accidental data loss. When a Pulumi resource is renamed without using aliases, the engine plans a create followed by a delete targeting the same cluster object. With server-side apply, the create silently updates the existing object, and the subsequent delete removes it — resulting in unexpected resource deletion.
  /// Enabling this option restores the previous upsert behavior for users who intentionally adopt existing cluster resources into Pulumi.
  ///
  /// This config can be specified in the following ways using this precedence:
  /// 1. This `upsertExistingObjects` parameter.
  /// 2. The `PULUMI_K8S_UPSERT_EXISTING_OBJECTS` environment variable.
  final pulumi.Input<bool?>? upsertExistingObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysRender': ?alwaysRender,
      'cluster': ?cluster,
      'clusterIdentifier': ?clusterIdentifier,
      'context': ?context,
      'deleteUnreachable': ?deleteUnreachable,
      'enableConfigMapMutable': ?enableConfigMapMutable,
      'enablePatchForce': ?enablePatchForce,
      'enableSecretMutable': ?enableSecretMutable,
      'enableServerSideApply': ?enableServerSideApply,
      'helmReleaseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            HelmReleaseSettings,
            Map<String, dynamic>
          >(helmReleaseSettings, (value) => value.toMap()),
      'kubeClientSettings':
          ?pulumi.Input.mapOptionalInputValue<
            KubeClientSettings,
            Map<String, dynamic>
          >(kubeClientSettings, (value) => value.toMap()),
      'kubeconfig': ?kubeconfig,
      'namespace': ?namespace,
      'renderYamlToDirectory': ?renderYamlToDirectory,
      'skipUpdateUnreachable': ?skipUpdateUnreachable,
      'suppressDeprecationWarnings': ?suppressDeprecationWarnings,
      'suppressHelmHookWarnings': ?suppressHelmHookWarnings,
      'upsertExistingObjects': ?upsertExistingObjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysRender: pulumi.decodeOptionalInput(
        map['alwaysRender'],
        pulumi.decodeBool,
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      deleteUnreachable: pulumi.decodeOptionalInput(
        map['deleteUnreachable'],
        pulumi.decodeBool,
      ),
      enableConfigMapMutable: pulumi.decodeOptionalInput(
        map['enableConfigMapMutable'],
        pulumi.decodeBool,
      ),
      enablePatchForce: pulumi.decodeOptionalInput(
        map['enablePatchForce'],
        pulumi.decodeBool,
      ),
      enableSecretMutable: pulumi.decodeOptionalInput(
        map['enableSecretMutable'],
        pulumi.decodeBool,
      ),
      enableServerSideApply: pulumi.decodeOptionalInput(
        map['enableServerSideApply'],
        pulumi.decodeBool,
      ),
      helmReleaseSettings: pulumi.decodeOptionalObjectInput(
        map['helmReleaseSettings'],
        HelmReleaseSettings.fromMap,
      ),
      kubeClientSettings: pulumi.decodeOptionalObjectInput(
        map['kubeClientSettings'],
        KubeClientSettings.fromMap,
      ),
      kubeconfig: pulumi.decodeOptionalInput(
        map['kubeconfig'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      renderYamlToDirectory: pulumi.decodeOptionalInput(
        map['renderYamlToDirectory'],
        pulumi.decodeString,
      ),
      skipUpdateUnreachable: pulumi.decodeOptionalInput(
        map['skipUpdateUnreachable'],
        pulumi.decodeBool,
      ),
      suppressDeprecationWarnings: pulumi.decodeOptionalInput(
        map['suppressDeprecationWarnings'],
        pulumi.decodeBool,
      ),
      suppressHelmHookWarnings: pulumi.decodeOptionalInput(
        map['suppressHelmHookWarnings'],
        pulumi.decodeBool,
      ),
      upsertExistingObjects: pulumi.decodeOptionalInput(
        map['upsertExistingObjects'],
        pulumi.decodeBool,
      ),
    );
  }
}
