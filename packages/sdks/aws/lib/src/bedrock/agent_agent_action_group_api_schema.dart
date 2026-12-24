// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_action_group_api_schema_s3.dart';

class const AgentAgentActionGroupApiSchema({
  /// JSON or YAML-formatted payload defining the OpenAPI schema for the action group. Only one of `payload` or `s3` can be specified.
  final pulumi.Input<String?>? payload,

  /// Details about the S3 object containing the OpenAPI schema for the action group. Only one of `s3` or `payload` can be specified. See `s3` Block for details.
  final pulumi.Input<AgentAgentActionGroupApiSchemaS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'payload': ?payload,
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentActionGroupApiSchemaS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentAgentActionGroupApiSchemaS3.fromMap,
      ),
    );
  }
}
