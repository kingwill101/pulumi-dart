// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_mcp_server_tool_annotation.dart';

class const GetMcpServerTool({
  /// Additional tool information.
  required final pulumi.Input<List<GetMcpServerToolAnnotation>> annotations,

  /// The description of the tool.
  required final pulumi.Input<String> description,

  /// The name of the tool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations':
          pulumi.Input.mapInputValue<
            List<GetMcpServerToolAnnotation>,
            List<Map<String, dynamic>>
          >(
            annotations,
            (value) =>
                pulumi.Input.encodeList<
                  GetMcpServerToolAnnotation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) =>
            pulumi.decodeObjectList(value, GetMcpServerToolAnnotation.fromMap),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
