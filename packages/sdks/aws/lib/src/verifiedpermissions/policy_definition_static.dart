// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyDefinitionStatic({
  /// Description of the static policy.
  final pulumi.Input<String?>? description,

  /// Statement of the static policy.
  required final pulumi.Input<String> statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'statement': statement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      statement: pulumi.decodeInput(map['statement'], pulumi.decodeString),
    );
  }
}
