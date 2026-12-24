// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSemanticGovernancePolicyMcpTools({
  /// The resource name of the McpServer in Agent Registry that is affected by this policy.
  /// Format: `projects/{project}/locations/{location}/mcpServers/{mcpServer}`
  required final pulumi.Input<String> mcpServer,

  /// The resource names of the McpTools used by the Agent that is affected by this policy.
  /// At least one tool must be listed.
  required final pulumi.Input<List<String>> tools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mcpServer': mcpServer, 'tools': tools};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mcpServer: pulumi.decodeInput(map['mcpServer'], pulumi.decodeString),
      tools: pulumi.decodeInput(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
