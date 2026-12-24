// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_iam_member_condition.dart';

/// {@template pulumi_securitycenter_source_iam_member_source_iam_member_args_doc}
/// The set of arguments for SourceIamMember.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_source_iam_member_source_iam_member_args_doc}
class const SourceIamMemberArgs({
  final pulumi.Input<SourceIamMemberCondition?>? condition,
  required final pulumi.Input<String> member,

  /// The organization whose Cloud Security Command Center the Source
  /// lives in.
  required final pulumi.Input<String> organization,
  required final pulumi.Input<String> role,
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            SourceIamMemberCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'member': member,
      'organization': organization,
      'role': role,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        SourceIamMemberCondition.fromMap,
      ),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
