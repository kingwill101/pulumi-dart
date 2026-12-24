// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataConnectorActionConfig({
  /// Params needed to configure the actions in the format of
  /// String-to-String (Key, Value) pairs. Contains connection
  /// credentials and configuration for the action connector.
  final pulumi.Input<Map<String, String>?>? actionParams,

  /// Whether to create a BAP (Business Application Platform) connection
  /// for this action connector.
  final pulumi.Input<bool?>? createBapConnection,

  /// (Output)
  /// Whether the action connector is fully configured. Set by the system
  /// after the action configuration is validated.
  final pulumi.Input<bool?>? isActionConfigured,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionParams': ?actionParams,
      'createBapConnection': ?createBapConnection,
      'isActionConfigured': ?isActionConfigured,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionParams: pulumi.decodeOptionalInput(
        map['actionParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createBapConnection: pulumi.decodeOptionalInput(
        map['createBapConnection'],
        pulumi.decodeBool,
      ),
      isActionConfigured: pulumi.decodeOptionalInput(
        map['isActionConfigured'],
        pulumi.decodeBool,
      ),
    );
  }
}
