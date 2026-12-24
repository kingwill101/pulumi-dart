// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_connector_spec_action.dart';

class const ToolConnectorSpec({
  /// Actions for the tool to use.
  /// Structure is documented below.
  required final pulumi.Input<List<ToolConnectorSpecAction>> actions,

  /// The full resource name of the referenced Integration Connectors Connection.
  /// Format: `projects/*/locations/*/connections/*`
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<ToolConnectorSpecAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  ToolConnectorSpecAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, ToolConnectorSpecAction.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
