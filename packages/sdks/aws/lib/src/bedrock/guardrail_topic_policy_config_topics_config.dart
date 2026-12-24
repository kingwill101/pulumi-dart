// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailTopicPolicyConfigTopicsConfig({
  /// Definition of topic in topic policy.
  required final pulumi.Input<String> definition,

  /// List of text examples.
  final pulumi.Input<List<String>?>? examples,

  /// Name of topic in topic policy.
  required final pulumi.Input<String> name,

  /// Type of topic in a policy.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition': definition,
      'examples': ?examples,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
