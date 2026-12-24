// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_path.dart';

/// {@template pulumi_cdn_web_agent_args_doc}
/// The set of arguments for WebAgent.
/// {@endtemplate}
/// {@macro pulumi_cdn_web_agent_args_doc}
class const WebAgentArgs({
  /// Optional textual description of the agent.
  final pulumi.Input<String?>? description,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// List of paths associated with the web agent.
  final pulumi.Input<List<AgentPath>?>? paths,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// System prompt for the web agent.
  final pulumi.Input<String?>? systemPrompt,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the web agent.
  final pulumi.Input<String?>? webAgentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'location': ?location,
      'paths':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) => pulumi.Input.encodeList<AgentPath, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceGroupName': resourceGroupName,
      'systemPrompt': ?systemPrompt,
      'tags': ?tags,
      'webAgentName': ?webAgentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(value, AgentPath.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      systemPrompt: pulumi.decodeOptionalInput(
        map['systemPrompt'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webAgentName: pulumi.decodeOptionalInput(
        map['webAgentName'],
        pulumi.decodeString,
      ),
    );
  }
}
