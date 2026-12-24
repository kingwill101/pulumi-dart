// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_opts.dart';

/// {@template pulumi_helm_sh_v3_release_args_doc}
/// The set of arguments for Release.
/// {@endtemplate}
/// {@macro pulumi_helm_sh_v3_release_args_doc}
class const ReleaseArgs({
  /// Whether to allow Null values in helm chart configs.
  final pulumi.Input<bool?>? allowNullValues,

  /// If set, installation process purges chart on fail. `skipAwait` will be disabled automatically if atomic is used.
  final pulumi.Input<bool?>? atomic,

  /// Chart name to be installed. A path may be used.
  required final pulumi.Input<String> chart,

  /// Allow deletion of new resources created in this upgrade when upgrade fails.
  final pulumi.Input<bool?>? cleanupOnFail,
  final pulumi.Input<String?>? compat,

  /// Create the namespace if it does not exist.
  final pulumi.Input<bool?>? createNamespace,

  /// Run helm dependency update before installing the chart.
  final pulumi.Input<bool?>? dependencyUpdate,

  /// Add a custom description
  final pulumi.Input<String?>? description,

  /// Use chart development versions, too. Equivalent to version '&gt;0.0.0-0'. If `version` is set, this is ignored.
  final pulumi.Input<bool?>? devel,

  /// Prevent CRD hooks from running, but run other hooks.  See helm install --no-crd-hook
  final pulumi.Input<bool?>? disableCRDHooks,

  /// If set, the installation process will not validate rendered templates against the Kubernetes OpenAPI Schema
  final pulumi.Input<bool?>? disableOpenapiValidation,

  /// Prevent hooks from running.
  final pulumi.Input<bool?>? disableWebhooks,

  /// Force resource update through delete/recreate if needed.
  final pulumi.Input<bool?>? forceUpdate,

  /// Location of public keys used for verification. Used only if `verify` is true
  final pulumi.Input<String?>? keyring,

  /// Run helm lint when planning.
  final pulumi.Input<bool?>? lint,

  /// The rendered manifests as JSON. Not yet supported.
  final pulumi.Input<Map<String, dynamic>?>? manifest,

  /// Limit the maximum number of revisions saved per release. Use 0 for no limit.
  final pulumi.Input<int?>? maxHistory,

  /// Release name.
  final pulumi.Input<String?>? name,

  /// Namespace to install the release into.
  final pulumi.Input<String?>? namespace,

  /// Postrender command to run.
  final pulumi.Input<String?>? postrender,

  /// Perform pods restart during upgrade/rollback.
  final pulumi.Input<bool?>? recreatePods,

  /// If set, render subchart notes along with the parent.
  final pulumi.Input<bool?>? renderSubchartNotes,

  /// Re-use the given name, even if that name is already used. This is unsafe in production
  final pulumi.Input<bool?>? replace,

  /// Specification defining the Helm chart repository to use.
  final pulumi.Input<RepositoryOpts?>? repositoryOpts,

  /// When upgrading, reset the values to the ones built into the chart.
  final pulumi.Input<bool?>? resetValues,

  /// Names of resources created by the release grouped by "kind/version".
  final pulumi.Input<Map<String, List<String>>?>? resourceNames,

  /// When upgrading, reuse the last release's values and merge in any overrides. If 'resetValues' is specified, this is ignored
  final pulumi.Input<bool?>? reuseValues,

  /// By default, the provider waits until all resources are in a ready state before marking the release as successful. Setting this to true will skip such await logic.
  final pulumi.Input<bool?>? skipAwait,

  /// If set, no CRDs will be installed. By default, CRDs are installed if not already present.
  final pulumi.Input<bool?>? skipCrds,

  /// If set, install/upgrade will skip the check for existing resource conflicts and take ownership of the matching resources, adopting any that are not already managed by this release. This mirrors the Helm `--take-ownership` flag.
  final pulumi.Input<bool?>? takeOwnership,

  /// Time in seconds to wait for any individual kubernetes operation.
  final pulumi.Input<int?>? timeout,

  /// List of assets (raw yaml files). Content is read and merged with values.
  final pulumi.Input<List<dynamic>?>? valueYamlFiles,

  /// Custom values set for the release.
  final pulumi.Input<Map<String, dynamic>?>? values,

  /// Verify the package before installing it.
  final pulumi.Input<bool?>? verify,

  /// Specify the exact chart version to install. If this is not specified, the latest version is installed.
  final pulumi.Input<String?>? version,

  /// Will wait until all Jobs have been completed before marking the release as successful. This is ignored if `skipAwait` is enabled.
  final pulumi.Input<bool?>? waitForJobs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNullValues': ?allowNullValues,
      'atomic': ?atomic,
      'chart': chart,
      'cleanupOnFail': ?cleanupOnFail,
      'compat': ?compat,
      'createNamespace': ?createNamespace,
      'dependencyUpdate': ?dependencyUpdate,
      'description': ?description,
      'devel': ?devel,
      'disableCRDHooks': ?disableCRDHooks,
      'disableOpenapiValidation': ?disableOpenapiValidation,
      'disableWebhooks': ?disableWebhooks,
      'forceUpdate': ?forceUpdate,
      'keyring': ?keyring,
      'lint': ?lint,
      'manifest': ?manifest,
      'maxHistory': ?maxHistory,
      'name': ?name,
      'namespace': ?namespace,
      'postrender': ?postrender,
      'recreatePods': ?recreatePods,
      'renderSubchartNotes': ?renderSubchartNotes,
      'replace': ?replace,
      'repositoryOpts':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryOpts,
            Map<String, dynamic>
          >(repositoryOpts, (value) => value.toMap()),
      'resetValues': ?resetValues,
      'resourceNames': ?resourceNames,
      'reuseValues': ?reuseValues,
      'skipAwait': ?skipAwait,
      'skipCrds': ?skipCrds,
      'takeOwnership': ?takeOwnership,
      'timeout': ?timeout,
      'valueYamlFiles': ?valueYamlFiles,
      'values': ?values,
      'verify': ?verify,
      'version': ?version,
      'waitForJobs': ?waitForJobs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNullValues: pulumi.decodeOptionalInput(
        map['allowNullValues'],
        pulumi.decodeBool,
      ),
      atomic: pulumi.decodeOptionalInput(map['atomic'], pulumi.decodeBool),
      chart: pulumi.decodeInput(map['chart'], pulumi.decodeString),
      cleanupOnFail: pulumi.decodeOptionalInput(
        map['cleanupOnFail'],
        pulumi.decodeBool,
      ),
      compat: pulumi.decodeOptionalInput(map['compat'], pulumi.decodeString),
      createNamespace: pulumi.decodeOptionalInput(
        map['createNamespace'],
        pulumi.decodeBool,
      ),
      dependencyUpdate: pulumi.decodeOptionalInput(
        map['dependencyUpdate'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      devel: pulumi.decodeOptionalInput(map['devel'], pulumi.decodeBool),
      disableCRDHooks: pulumi.decodeOptionalInput(
        map['disableCRDHooks'],
        pulumi.decodeBool,
      ),
      disableOpenapiValidation: pulumi.decodeOptionalInput(
        map['disableOpenapiValidation'],
        pulumi.decodeBool,
      ),
      disableWebhooks: pulumi.decodeOptionalInput(
        map['disableWebhooks'],
        pulumi.decodeBool,
      ),
      forceUpdate: pulumi.decodeOptionalInput(
        map['forceUpdate'],
        pulumi.decodeBool,
      ),
      keyring: pulumi.decodeOptionalInput(map['keyring'], pulumi.decodeString),
      lint: pulumi.decodeOptionalInput(map['lint'], pulumi.decodeBool),
      manifest: pulumi.decodeOptionalInput(
        map['manifest'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      maxHistory: pulumi.decodeOptionalInput(
        map['maxHistory'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      postrender: pulumi.decodeOptionalInput(
        map['postrender'],
        pulumi.decodeString,
      ),
      recreatePods: pulumi.decodeOptionalInput(
        map['recreatePods'],
        pulumi.decodeBool,
      ),
      renderSubchartNotes: pulumi.decodeOptionalInput(
        map['renderSubchartNotes'],
        pulumi.decodeBool,
      ),
      replace: pulumi.decodeOptionalInput(map['replace'], pulumi.decodeBool),
      repositoryOpts: pulumi.decodeOptionalObjectInput(
        map['repositoryOpts'],
        RepositoryOpts.fromMap,
      ),
      resetValues: pulumi.decodeOptionalInput(
        map['resetValues'],
        pulumi.decodeBool,
      ),
      resourceNames: pulumi.decodeOptionalInput(
        map['resourceNames'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      reuseValues: pulumi.decodeOptionalInput(
        map['reuseValues'],
        pulumi.decodeBool,
      ),
      skipAwait: pulumi.decodeOptionalInput(
        map['skipAwait'],
        pulumi.decodeBool,
      ),
      skipCrds: pulumi.decodeOptionalInput(map['skipCrds'], pulumi.decodeBool),
      takeOwnership: pulumi.decodeOptionalInput(
        map['takeOwnership'],
        pulumi.decodeBool,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      valueYamlFiles: pulumi.decodeOptionalInput(
        map['valueYamlFiles'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      waitForJobs: pulumi.decodeOptionalInput(
        map['waitForJobs'],
        pulumi.decodeBool,
      ),
    );
  }
}
