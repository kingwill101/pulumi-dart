// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a computed property
class const ComputedPropertyResponse({
  /// The name of a computed property, for example - "cp_lowerName"
  final pulumi.Input<String?>? name,

  /// The query that evaluates the value for computed property, for example - "SELECT VALUE LOWER(c.name) FROM c"
  final pulumi.Input<String?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'query': ?query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
    );
  }
}
