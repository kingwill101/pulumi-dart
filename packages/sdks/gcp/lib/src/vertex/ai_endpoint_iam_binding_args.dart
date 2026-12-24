// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_iam_binding_condition.dart';

/// {@template pulumi_vertex_ai_endpoint_iam_binding_ai_endpoint_iam_binding_args_doc}
/// The set of arguments for AiEndpointIamBinding.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_endpoint_iam_binding_ai_endpoint_iam_binding_args_doc}
class const AiEndpointIamBindingArgs({
  final pulumi.Input<AiEndpointIamBindingCondition?>? condition,
  required final pulumi.Input<String> endpoint,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<List<String>> members,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointIamBindingCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'endpoint': endpoint,
      'location': ?location,
      'members': members,
      'project': ?project,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AiEndpointIamBindingCondition.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
