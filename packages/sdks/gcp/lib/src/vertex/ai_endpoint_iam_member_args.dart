// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_iam_member_condition.dart';

/// {@template pulumi_vertex_ai_endpoint_iam_member_ai_endpoint_iam_member_args_doc}
/// The set of arguments for AiEndpointIamMember.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_endpoint_iam_member_ai_endpoint_iam_member_args_doc}
class const AiEndpointIamMemberArgs({
  final pulumi.Input<AiEndpointIamMemberCondition?>? condition,
  required final pulumi.Input<String> endpoint,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> member,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointIamMemberCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'endpoint': endpoint,
      'location': ?location,
      'member': member,
      'project': ?project,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AiEndpointIamMemberCondition.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
