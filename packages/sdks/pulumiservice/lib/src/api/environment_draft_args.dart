// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_environment_draft_args_doc}
/// The set of arguments for EnvironmentDraft.
/// {@endtemplate}
/// {@macro pulumi_api_esc_environment_draft_args_doc}
class const EnvironmentDraftArgs({
  /// The change request ID
  final pulumi.Input<String?>? changeRequestId,

  /// The environment name
  required final pulumi.Input<String> envName,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeRequestId': ?changeRequestId,
      'envName': envName,
      'orgName': orgName,
      'projectName': projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeRequestId: pulumi.decodeOptionalInput(
        map['changeRequestId'],
        pulumi.decodeString,
      ),
      envName: pulumi.decodeInput(map['envName'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
    );
  }
}
