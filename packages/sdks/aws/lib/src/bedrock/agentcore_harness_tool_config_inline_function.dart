// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessToolConfigInlineFunction({
  /// Description of the inline function.
  required final pulumi.Input<String> description,

  /// JSON string defining the input schema for the function.
  required final pulumi.Input<String> inputSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'inputSchema': inputSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      inputSchema: pulumi.decodeInput(map['inputSchema'], pulumi.decodeString),
    );
  }
}
