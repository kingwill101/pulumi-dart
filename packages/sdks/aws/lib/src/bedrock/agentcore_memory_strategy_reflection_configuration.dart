// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyReflectionConfiguration({
  /// Namespace templates over which to create reflections. Can be less nested than episode namespaces.
  required final pulumi.Input<List<String>> namespaceTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaceTemplates': namespaceTemplates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceTemplates: pulumi.decodeInput(
        map['namespaceTemplates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
