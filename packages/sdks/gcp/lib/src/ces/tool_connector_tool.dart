// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_connector_tool_action.dart';

class const ToolConnectorTool({
  /// (Output)
  /// Action for the tool to use.
  /// Structure is documented below.
  final pulumi.Input<List<ToolConnectorToolAction>?>? actions,

  /// (Output)
  /// Configures how authentication is handled in Integration Connectors. By default, an admin authentication is passed in the Integration Connectors API requests. You can override it with a different end-user authentication config. Note: The Connection must have authentication override enabled in order to specify an EUC configuration here - otherwise, the ConnectorTool creation will fail. See https://cloud.google.com/application-integration/docs/configure-connectors-task#configure-authentication-override for details. Represents a JSON object.
  final pulumi.Input<String?>? authConfig,

  /// (Output)
  /// The full resource name of the referenced Integration Connectors Connection. Format: projects/{project}/locations/{location}/connections/{connection}
  final pulumi.Input<String?>? connection,

  /// (Output)
  /// The description of the system tool.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// The name of the system tool.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolConnectorToolAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  ToolConnectorToolAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authConfig': ?authConfig,
      'connection': ?connection,
      'description': ?description,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, ToolConnectorToolAction.fromMap),
      ),
      authConfig: pulumi.decodeOptionalInput(
        map['authConfig'],
        pulumi.decodeString,
      ),
      connection: pulumi.decodeOptionalInput(
        map['connection'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
