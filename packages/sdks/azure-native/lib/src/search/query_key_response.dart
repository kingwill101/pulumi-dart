// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an API key for a given Azure AI Search service that conveys read-only permissions on the docs collection of an index.
class const QueryKeyResponse({
  /// The value of the query API key.
  required final pulumi.Input<String> key,

  /// The name of the query API key. Query names are optional, but assigning a name can help you remember how it's used.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
