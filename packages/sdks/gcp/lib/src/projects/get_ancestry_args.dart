// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_get_ancestry_get_ancestry_args_doc}
/// Arguments for getAncestry.
/// {@endtemplate}
/// {@macro pulumi_projects_get_ancestry_get_ancestry_args_doc}
class const GetAncestryArgs({
  /// The ID of the project. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
