// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_environment_args_doc}
/// Arguments for getEnvironment.
/// {@endtemplate}
/// {@macro pulumi_index_get_environment_args_doc}
class const GetEnvironmentArgs({
  /// The environment name.
  required final pulumi.Input<String> name,

  /// The Pulumi Cloud organization that owns the environment.
  required final pulumi.Input<String> organizationName,

  /// The ESC project name. Defaults to `default`.
  final pulumi.Input<String?>? projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'organizationName': organizationName,
      'projectName': ?projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
    );
  }
}
