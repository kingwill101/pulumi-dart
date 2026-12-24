// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_revision_tag_args_doc}
/// The set of arguments for RevisionTag.
/// {@endtemplate}
/// {@macro pulumi_api_esc_revision_tag_args_doc}
class const RevisionTagArgs({
  /// The environment name
  required final pulumi.Input<String> envName,

  /// The name
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// The revision
  final pulumi.Input<int?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envName': envName,
      'name': name,
      'orgName': orgName,
      'projectName': projectName,
      'revision': ?revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envName: pulumi.decodeInput(map['envName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
    );
  }
}
