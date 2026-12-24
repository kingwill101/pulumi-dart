// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synthetics_get_runtime_version_get_runtime_version_args_doc}
/// Arguments for getRuntimeVersion.
/// {@endtemplate}
/// {@macro pulumi_synthetics_get_runtime_version_get_runtime_version_args_doc}
class const GetRuntimeVersionArgs({
  /// Whether the latest version of the runtime should be fetched. Conflicts with `version`. Valid values: `true`.
  final pulumi.Input<bool?>? latest,

  /// Name prefix of the runtime version (for example, `syn-nodejs-puppeteer`).
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> prefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Version of the runtime to be fetched (for example, `9.0`). Conflicts with `latest`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latest': ?latest,
      'prefix': prefix,
      'region': ?region,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeBool),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
