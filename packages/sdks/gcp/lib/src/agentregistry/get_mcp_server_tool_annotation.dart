// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMcpServerToolAnnotation({
  /// If true, the tool may perform destructive updates to its environment. If false, the tool performs only additive updates.
  required final pulumi.Input<bool> destructiveHint,

  /// If true, calling the tool repeatedly with the same arguments will have no additional effect on the its environment.
  required final pulumi.Input<bool> idempotentHint,

  /// If true, this tool may interact with an “open world” of external entities. If false, the tool’s domain of interaction is closed. For example, the world of a web search tool is open, whereas that of a memory tool is not
  required final pulumi.Input<bool> openWorldHint,

  /// If true, the tool does not modify its environment.
  required final pulumi.Input<bool> readOnlyHint,

  /// A human-readable title for the tool.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destructiveHint': destructiveHint,
      'idempotentHint': idempotentHint,
      'openWorldHint': openWorldHint,
      'readOnlyHint': readOnlyHint,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destructiveHint: pulumi.decodeInput(
        map['destructiveHint'],
        pulumi.decodeBool,
      ),
      idempotentHint: pulumi.decodeInput(
        map['idempotentHint'],
        pulumi.decodeBool,
      ),
      openWorldHint: pulumi.decodeInput(
        map['openWorldHint'],
        pulumi.decodeBool,
      ),
      readOnlyHint: pulumi.decodeInput(map['readOnlyHint'], pulumi.decodeBool),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
