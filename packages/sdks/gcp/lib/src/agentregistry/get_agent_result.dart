// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_protocol.dart';
import 'get_agent_skill.dart';

/// Result data returned by getAgent.
class const GetAgentResult({
  final String? agentId,

  /// Attributes of the Agent.
  final Map<String, String>? attributes,

  /// Create time.
  final String? createTime,

  /// Obtained from the A2A Agent Card. The description of the Agent.
  final String? description,

  /// Obtained from the A2A Agent Card. The display name of the Agent.
  final String? displayName,
  final String? filter,

  /// The OSS Agent framework used to develop the Agent. Currently supported values: "google-adk", "langchain", "langgraph", "ag2", "llama-index", "custom".
  final String? framework,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,

  /// The connection details for the Agent.
  final List<GetAgentProtocol>? protocols,

  /// Obtained from the A2A Agent Card. Skills represent the ability of an Agent. It is largely a descriptive concept but represents a more focused set of behaviors that the Agent is likely to succeed at.
  final List<GetAgentSkill>? skills,

  /// Update time.
  final String? updateTime,

  /// The URN of the Agent.
  final String? urn,

  /// Obtained from the A2A Agent Card. Contains the version of the Agent.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'attributes': ?attributes,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'filter': ?filter,
      'framework': ?framework,
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'protocols': ?switch (protocols) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAgentProtocol, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'skills': ?switch (skills) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAgentSkill, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updateTime': ?updateTime,
      'urn': ?urn,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptional(map['agentId'], pulumi.decodeString),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      framework: pulumi.decodeOptional(map['framework'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeObjectList(value, GetAgentProtocol.fromMap),
      ),
      skills: pulumi.decodeOptional(
        map['skills'],
        (value) => pulumi.decodeObjectList(value, GetAgentSkill.fromMap),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
