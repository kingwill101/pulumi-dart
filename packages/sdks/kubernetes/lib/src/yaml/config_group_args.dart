// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_yaml_v2_config_group_args_doc}
/// The set of arguments for ConfigGroup.
/// {@endtemplate}
/// {@macro pulumi_yaml_v2_config_group_args_doc}
class const ConfigGroupArgs({
  /// Set of paths and/or URLs to Kubernetes manifest files. Supports glob patterns.
  final pulumi.Input<List<String>?>? files,

  /// Objects representing Kubernetes resource configurations.
  final pulumi.Input<List<dynamic>?>? objs,

  /// A prefix for the auto-generated resource names. Defaults to the name of the ConfigGroup. Example: A resource created with resourcePrefix="foo" would produce a resource named "foo-resourceName".
  final pulumi.Input<String?>? resourcePrefix,

  /// Indicates that child resources should skip the await logic. Defaults to `false`.
  final pulumi.Input<bool?>? skipAwait,

  /// A Kubernetes YAML manifest containing Kubernetes resource configuration(s).
  final pulumi.Input<String?>? yaml,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files': ?files,
      'objs': ?objs,
      'resourcePrefix': ?resourcePrefix,
      'skipAwait': ?skipAwait,
      'yaml': ?yaml,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objs: pulumi.decodeOptionalInput(
        map['objs'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
      skipAwait: pulumi.decodeOptionalInput(
        map['skipAwait'],
        pulumi.decodeBool,
      ),
      yaml: pulumi.decodeOptionalInput(map['yaml'], pulumi.decodeString),
    );
  }
}
