// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fetch_opts.dart';

/// {@template pulumi_helm_sh_v3_chart_args_doc}
/// The set of arguments for Chart.
/// {@endtemplate}
/// {@macro pulumi_helm_sh_v3_chart_args_doc}
class const ChartArgs({
  /// The name of the chart to deploy. If [repo] is provided, this chart name will be prefixed by the repo name. Example: repo: "stable", chart: "nginx-ingress" -&gt; "stable/nginx-ingress" Example: chart: "stable/nginx-ingress" -&gt; "stable/nginx-ingress"
  ///
  /// Required if specifying `ChartOpts` for a remote chart.
  final pulumi.Input<String?>? chart,

  /// Additional options to customize the fetching of the Helm chart.
  final pulumi.Input<FetchOpts?>? fetchOpts,

  /// The optional namespace to install chart resources into.
  final pulumi.Input<String?>? namespace,

  /// The path to the chart directory which contains the `Chart.yaml` file.
  ///
  /// Required if specifying `LocalChartOpts`.
  final pulumi.Input<String?>? path,

  /// The repository name of the chart to deploy. Example: "stable".
  ///
  /// Used only when specifying options for a remote chart.
  final pulumi.Input<String?>? repo,

  /// An optional prefix for the auto-generated resource names. Example: A resource created with resourcePrefix="foo" would produce a resource named "foo-resourceName".
  final pulumi.Input<String?>? resourcePrefix,

  /// Optional array of transformations to apply to resources that will be created by this chart prior to creation. Allows customization of the chart behaviour without directly modifying the chart itself.
  final pulumi.Input<List<dynamic>?>? transformations_,

  /// Overrides for chart values.
  final pulumi.Input<Map<String, dynamic>?>? values,

  /// The version of the chart to deploy. If not provided, the latest version will be deployed.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chart': ?chart,
      'fetchOpts':
          ?pulumi.Input.mapOptionalInputValue<FetchOpts, Map<String, dynamic>>(
            fetchOpts,
            (value) => value.toMap(),
          ),
      'namespace': ?namespace,
      'path': ?path,
      'repo': ?repo,
      'resourcePrefix': ?resourcePrefix,
      'transformations': ?transformations_,
      'values': ?values,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chart: pulumi.decodeOptionalInput(map['chart'], pulumi.decodeString),
      fetchOpts: pulumi.decodeOptionalObjectInput(
        map['fetchOpts'],
        FetchOpts.fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      repo: pulumi.decodeOptionalInput(map['repo'], pulumi.decodeString),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
