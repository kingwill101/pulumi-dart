// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_index_environment_args_doc}
class EnvironmentArgs {
  /// Environment name.
  final pulumi.Input<String> name;

  /// Organization name.
  final pulumi.Input<String> organization;

  /// Project name.
  final pulumi.Input<String?>? project;

  /// Environment's yaml file.
  final pulumi.Input<dynamic> yaml;

  /// Creates a new [EnvironmentArgs].
  /// [name] Environment name.
  /// [organization] Organization name.
  /// [project] Project name.
  /// [yaml] Environment's yaml file.
  new({
    required this.name,
    required this.organization,
    pulumi.Input<String?>? project,
    required this.yaml,
  }) : project = project ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'organization': organization,
      'project': ?project,
      'yaml': yaml,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      yaml: pulumi.decodeInput(map['yaml'], (value) => value),
    );
  }
}
