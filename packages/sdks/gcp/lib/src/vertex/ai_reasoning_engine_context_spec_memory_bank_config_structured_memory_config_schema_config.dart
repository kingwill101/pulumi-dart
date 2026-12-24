// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfigSchemaConfig({
  /// Required. Unique ID identifying the memory schema.
  required final pulumi.Input<String> id,

  /// Optional. The memory schema defined as an OpenAPI Schema Object JSON string.
  final pulumi.Input<String?>? memorySchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'memorySchema': ?memorySchema};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      memorySchema: pulumi.decodeOptionalInput(
        map['memorySchema'],
        pulumi.decodeString,
      ),
    );
  }
}
