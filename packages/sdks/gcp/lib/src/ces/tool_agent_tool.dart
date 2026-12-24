// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolAgentTool({
  /// Optional. The resource name of the agent that is the entry point of the tool.
  /// Format: projects/{project}/locations/{location}/agents/{agent}
  final pulumi.Input<String?>? agent,

  /// Optional. Description of the tool's purpose.
  final pulumi.Input<String?>? description,

  /// Required. The name of the agent tool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agent': ?agent,
      'description': ?description,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeOptionalInput(map['agent'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
