// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_tool_fake_config_code_block.dart';

class const ToolsetToolFakeConfig({
  /// Code block which will be executed instead of a real tool call.
  /// Structure is documented below.
  final pulumi.Input<ToolsetToolFakeConfigCodeBlock?>? codeBlock,

  /// Whether the tool is using fake mode.
  final pulumi.Input<bool?>? enableFakeMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeBlock':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetToolFakeConfigCodeBlock,
            Map<String, dynamic>
          >(codeBlock, (value) => value.toMap()),
      'enableFakeMode': ?enableFakeMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeBlock: pulumi.decodeOptionalObjectInput(
        map['codeBlock'],
        ToolsetToolFakeConfigCodeBlock.fromMap,
      ),
      enableFakeMode: pulumi.decodeOptionalInput(
        map['enableFakeMode'],
        pulumi.decodeBool,
      ),
    );
  }
}
