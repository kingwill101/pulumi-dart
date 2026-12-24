// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_yaml_v2_config_file_args_doc}
/// The set of arguments for ConfigFile.
/// {@endtemplate}
/// {@macro pulumi_yaml_v2_config_file_args_doc}
class const ConfigFileArgs({
  /// Path or URL to a Kubernetes manifest file. File must exist.
  required final pulumi.Input<String> file,

  /// A prefix for the auto-generated resource names. Defaults to the name of the ConfigFile. Example: A resource created with resourcePrefix="foo" would produce a resource named "foo-resourceName".
  final pulumi.Input<String?>? resourcePrefix,

  /// Indicates that child resources should skip the await logic. Defaults to `false`.
  final pulumi.Input<bool?>? skipAwait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file': file,
      'resourcePrefix': ?resourcePrefix,
      'skipAwait': ?skipAwait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
      skipAwait: pulumi.decodeOptionalInput(
        map['skipAwait'],
        pulumi.decodeBool,
      ),
    );
  }
}
