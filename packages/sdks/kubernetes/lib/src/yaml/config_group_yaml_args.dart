// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_yaml_config_group_yaml_args_doc}
/// The set of arguments for ConfigGroup.
/// {@endtemplate}
/// {@macro pulumi_yaml_config_group_yaml_args_doc}
class const ConfigGroupYamlArgs({
  /// Set of paths or a URLs that uniquely identify files.
  final pulumi.Input<dynamic>? files,

  /// Objects representing Kubernetes resources.
  final pulumi.Input<dynamic>? objs,

  /// An optional prefix for the auto-generated resource names. Example: A resource created with resourcePrefix="foo" would produce a resource named "foo-resourceName".
  final pulumi.Input<String?>? resourcePrefix,

  /// A set of transformations to apply to Kubernetes resource definitions before registering with engine.
  final pulumi.Input<List<dynamic>?>? transformations_,

  /// YAML text containing Kubernetes resource definitions.
  final pulumi.Input<dynamic>? yaml,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files': ?files,
      'objs': ?objs,
      'resourcePrefix': ?resourcePrefix,
      'transformations': ?transformations_,
      'yaml': ?yaml,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeOptionalInput(map['files'], (value) => value),
      objs: pulumi.decodeOptionalInput(map['objs'], (value) => value),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      yaml: pulumi.decodeOptionalInput(map['yaml'], (value) => value),
    );
  }
}
