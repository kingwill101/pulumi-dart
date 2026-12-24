// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_knowledge_source_args_doc}
/// Arguments for getKnowledgeSource.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_knowledge_source_args_doc}
class const GetKnowledgeSourceArgs({
  /// The name of the knowledge source.
  required final pulumi.Input<String> knowledgeSourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the web agent.
  required final pulumi.Input<String> webAgentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knowledgeSourceName': knowledgeSourceName,
      'resourceGroupName': resourceGroupName,
      'webAgentName': webAgentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeSourceName: pulumi.decodeInput(
        map['knowledgeSourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      webAgentName: pulumi.decodeInput(
        map['webAgentName'],
        pulumi.decodeString,
      ),
    );
  }
}
