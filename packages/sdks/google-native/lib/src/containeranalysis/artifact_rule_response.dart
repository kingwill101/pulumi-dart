// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an object to declare an in-toto artifact rule
class const ArtifactRuleResponse({
  required final pulumi.Input<List<String>> artifactRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'artifactRule': artifactRule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactRule: pulumi.decodeInput(
        map['artifactRule'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
