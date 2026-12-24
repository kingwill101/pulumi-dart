// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_knowledge_source_args_doc}
/// The set of arguments for KnowledgeSource.
/// {@endtemplate}
/// {@macro pulumi_cdn_knowledge_source_args_doc}
class const KnowledgeSourceArgs({
  /// Description of the knowledge source.
  final pulumi.Input<String?>? description,

  /// The name of the knowledge source.
  final pulumi.Input<String?>? knowledgeSourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Format or origin of the knowledge source.
  required final pulumi.Input<dynamic> sourceType,

  /// Specifies the units of time for scheduling update intervals for the knowledge source.
  final pulumi.Input<dynamic>? updateFrequency,

  /// Endpoint or location of the knowledge source.
  required final pulumi.Input<String> url,

  /// The name of the web agent.
  required final pulumi.Input<String> webAgentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'knowledgeSourceName': ?knowledgeSourceName,
      'resourceGroupName': resourceGroupName,
      'sourceType': sourceType,
      'updateFrequency': ?updateFrequency,
      'url': url,
      'webAgentName': webAgentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      knowledgeSourceName: pulumi.decodeOptionalInput(
        map['knowledgeSourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], (value) => value),
      updateFrequency: pulumi.decodeOptionalInput(
        map['updateFrequency'],
        (value) => value,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      webAgentName: pulumi.decodeInput(
        map['webAgentName'],
        pulumi.decodeString,
      ),
    );
  }
}
