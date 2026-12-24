// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_connector_toolset_auth_config.dart';
import 'toolset_connector_toolset_connector_action.dart';

class const ToolsetConnectorToolset({
  /// Configures how authentication is handled in Integration Connectors.
  /// Structure is documented below.
  final pulumi.Input<ToolsetConnectorToolsetAuthConfig?>? authConfig,

  /// The full resource name of the referenced Integration Connectors
  /// Connection.
  /// Format:
  /// `projects/{project}/locations/{location}/connections/{connection}`
  required final pulumi.Input<String> connection,

  /// The list of connector actions/entity operations to generate tools for.
  /// Structure is documented below.
  required final pulumi.Input<List<ToolsetConnectorToolsetConnectorAction>>
  connectorActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetConnectorToolsetAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'connection': connection,
      'connectorActions':
          pulumi.Input.mapInputValue<
            List<ToolsetConnectorToolsetConnectorAction>,
            List<Map<String, dynamic>>
          >(
            connectorActions,
            (value) =>
                pulumi.Input.encodeList<
                  ToolsetConnectorToolsetConnectorAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        ToolsetConnectorToolsetAuthConfig.fromMap,
      ),
      connection: pulumi.decodeInput(map['connection'], pulumi.decodeString),
      connectorActions: pulumi.decodeInput(
        map['connectorActions'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolsetConnectorToolsetConnectorAction.fromMap,
        ),
      ),
    );
  }
}
