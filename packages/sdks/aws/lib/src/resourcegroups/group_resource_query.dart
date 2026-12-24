// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupResourceQuery({
  /// The resource query as a JSON string.
  required final pulumi.Input<String> query,

  /// The type of the resource query. Defaults to `TAG_FILTERS_1_0`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': query, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
