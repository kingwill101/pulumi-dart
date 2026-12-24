// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'post_renderer.dart';
import 'repository_opts_helm_sh_v4.dart';

/// {@template pulumi_helm_sh_v4_chart_helm_sh_v4_args_doc}
/// The set of arguments for Chart.
/// {@endtemplate}
/// {@macro pulumi_helm_sh_v4_chart_helm_sh_v4_args_doc}
class const ChartHelmShV4Args({
  /// Chart name to be installed. A path may be used.
  required final pulumi.Input<String> chart,

  /// Run helm dependency update before installing the chart.
  final pulumi.Input<bool?>? dependencyUpdate,

  /// Use chart development versions, too. Equivalent to version '&gt;0.0.0-0'. If `version` is set, this is ignored.
  final pulumi.Input<bool?>? devel,

  /// By default, Helm hook resources (those annotated with `helm.sh/hook`) are omitted from the rendered output. When the provider is configured with `renderYamlToDirectory`, set this to true to include hook resources in the rendered manifests so that another tool (e.g. Argo CD) can apply them. Test hooks (`helm.sh/hook: test`) are always excluded. This setting has no effect outside of render mode, where hooks are not supported.
  final pulumi.Input<bool?>? includeHooks,

  /// Location of public keys used for verification. Used only if `verify` is true
  final pulumi.Input<dynamic>? keyring,

  /// The Kubernetes version used for Capabilities.KubeVersion when rendering the chart (equivalent to `helm template --kube-version`). If not specified, the version is discovered from the connected cluster.
  final pulumi.Input<String?>? kubeVersion,

  /// Release name.
  final pulumi.Input<String?>? name,

  /// Namespace for the release.
  final pulumi.Input<String?>? namespace,

  /// Use insecure HTTP for the chart download instead of HTTPS.
  final pulumi.Input<bool?>? plainHttp,

  /// Specification defining the post-renderer to use.
  final pulumi.Input<PostRenderer?>? postRenderer,

  /// Specification defining the Helm chart repository to use.
  final pulumi.Input<RepositoryOptsHelmShV4?>? repositoryOpts,

  /// An optional prefix for the auto-generated resource names. Example: A resource created with resourcePrefix="foo" would produce a resource named "foo:resourceName".
  final pulumi.Input<String?>? resourcePrefix,

  /// By default, the provider waits until all resources are in a ready state before marking the release as successful. Setting this to true will skip such await logic.
  final pulumi.Input<bool?>? skipAwait,

  /// If set, no CRDs will be installed. By default, CRDs are installed if not already present.
  final pulumi.Input<bool?>? skipCrds,

  /// If set, disable JSON schema validation. By default, values are validated against the chart's schema.
  final pulumi.Input<bool?>? skipSchemaValidation,

  /// List of assets (raw yaml files). Content is read and merged with values.
  final pulumi.Input<List<dynamic>?>? valueYamlFiles,

  /// Custom values set for the release.
  final pulumi.Input<Map<String, dynamic>?>? values,

  /// Verify the chart's integrity.
  final pulumi.Input<bool?>? verify,

  /// Specify the chart version to install. If this is not specified, the latest version is installed.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chart': chart,
      'dependencyUpdate': ?dependencyUpdate,
      'devel': ?devel,
      'includeHooks': ?includeHooks,
      'keyring': ?keyring,
      'kubeVersion': ?kubeVersion,
      'name': ?name,
      'namespace': ?namespace,
      'plainHttp': ?plainHttp,
      'postRenderer':
          ?pulumi.Input.mapOptionalInputValue<
            PostRenderer,
            Map<String, dynamic>
          >(postRenderer, (value) => value.toMap()),
      'repositoryOpts':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryOptsHelmShV4,
            Map<String, dynamic>
          >(repositoryOpts, (value) => value.toMap()),
      'resourcePrefix': ?resourcePrefix,
      'skipAwait': ?skipAwait,
      'skipCrds': ?skipCrds,
      'skipSchemaValidation': ?skipSchemaValidation,
      'valueYamlFiles': ?valueYamlFiles,
      'values': ?values,
      'verify': ?verify,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chart: pulumi.decodeInput(map['chart'], pulumi.decodeString),
      dependencyUpdate: pulumi.decodeOptionalInput(
        map['dependencyUpdate'],
        pulumi.decodeBool,
      ),
      devel: pulumi.decodeOptionalInput(map['devel'], pulumi.decodeBool),
      includeHooks: pulumi.decodeOptionalInput(
        map['includeHooks'],
        pulumi.decodeBool,
      ),
      keyring: pulumi.decodeOptionalInput(map['keyring'], (value) => value),
      kubeVersion: pulumi.decodeOptionalInput(
        map['kubeVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      plainHttp: pulumi.decodeOptionalInput(
        map['plainHttp'],
        pulumi.decodeBool,
      ),
      postRenderer: pulumi.decodeOptionalObjectInput(
        map['postRenderer'],
        PostRenderer.fromMap,
      ),
      repositoryOpts: pulumi.decodeOptionalObjectInput(
        map['repositoryOpts'],
        RepositoryOptsHelmShV4.fromMap,
      ),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
      skipAwait: pulumi.decodeOptionalInput(
        map['skipAwait'],
        pulumi.decodeBool,
      ),
      skipCrds: pulumi.decodeOptionalInput(map['skipCrds'], pulumi.decodeBool),
      skipSchemaValidation: pulumi.decodeOptionalInput(
        map['skipSchemaValidation'],
        pulumi.decodeBool,
      ),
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
    );
  }
}
