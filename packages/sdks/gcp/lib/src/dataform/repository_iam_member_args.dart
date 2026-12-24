// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_iam_member_condition.dart';

/// {@template pulumi_dataform_repository_iam_member_repository_iam_member_args_doc}
/// The set of arguments for RepositoryIamMember.
/// {@endtemplate}
/// {@macro pulumi_dataform_repository_iam_member_repository_iam_member_args_doc}
class const RepositoryIamMemberArgs({
  final pulumi.Input<RepositoryIamMemberCondition?>? condition,
  required final pulumi.Input<String> member,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? region,
  required final pulumi.Input<String> repository,
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryIamMemberCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'member': member,
      'project': ?project,
      'region': ?region,
      'repository': repository,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        RepositoryIamMemberCondition.fromMap,
      ),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
