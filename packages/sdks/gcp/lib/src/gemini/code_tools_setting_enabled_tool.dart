// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_tools_setting_enabled_tool_config.dart';

class const CodeToolsSettingEnabledTool({
  /// Link to the Dev Connect Account Connector that holds the user credentials.
  /// projects/{project}/locations/{location}/accountConnectors/{account_connector_id}
  final pulumi.Input<String?>? accountConnector,

  /// Configuration parameters for the tool.
  /// Structure is documented below.
  final pulumi.Input<List<CodeToolsSettingEnabledToolConfig>?>? configs,

  /// Handle used to invoke the tool.
  required final pulumi.Input<String> handle,

  /// Link to the Tool
  required final pulumi.Input<String> tool,

  /// Overridden URI, if allowed by Tool.
  final pulumi.Input<String?>? uriOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountConnector': ?accountConnector,
      'configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CodeToolsSettingEnabledToolConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  CodeToolsSettingEnabledToolConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'handle': handle,
      'tool': tool,
      'uriOverride': ?uriOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountConnector: pulumi.decodeOptionalInput(
        map['accountConnector'],
        pulumi.decodeString,
      ),
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          CodeToolsSettingEnabledToolConfig.fromMap,
        ),
      ),
      handle: pulumi.decodeInput(map['handle'], pulumi.decodeString),
      tool: pulumi.decodeInput(map['tool'], pulumi.decodeString),
      uriOverride: pulumi.decodeOptionalInput(
        map['uriOverride'],
        pulumi.decodeString,
      ),
    );
  }
}
