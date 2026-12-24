// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_index_project_project_args_doc}
class const ProjectArgs({
  /// the description of the project
  final pulumi.Input<String?>? description,

  /// the environment of the project's resources. The possible values are: `Development`, `Staging`, `Production`)
  final pulumi.Input<String?>? environment,

  /// a boolean indicating whether or not the project is the default project. (Default: "false")
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Project
  final pulumi.Input<String?>? name,

  /// the purpose of the project, (Default: "Web Application")
  final pulumi.Input<String?>? purpose,

  /// a list of uniform resource names (URNs) for the resources associated with the project
  final pulumi.Input<List<String>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environment': ?environment,
      'isDefault': ?isDefault,
      'name': ?name,
      'purpose': ?purpose,
      'resources': ?resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      purpose: pulumi.decodeOptionalInput(map['purpose'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
