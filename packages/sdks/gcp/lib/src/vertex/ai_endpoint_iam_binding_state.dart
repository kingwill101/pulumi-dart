// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_iam_binding_condition.dart';

/// Input properties used for looking up and filtering AiEndpointIamBinding resources.
class const AiEndpointIamBindingState({
  final pulumi.Input<AiEndpointIamBindingCondition?>? condition,
  final pulumi.Input<String?>? endpoint,
  final pulumi.Input<String?>? etag,
  final pulumi.Input<String?>? location,
  final pulumi.Input<List<String>?>? members,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointIamBindingCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'etag': ?etag,
      'location': ?location,
      'members': ?members,
      'project': ?project,
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AiEndpointIamBindingCondition.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
