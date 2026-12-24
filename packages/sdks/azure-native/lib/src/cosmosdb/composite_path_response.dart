// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CompositePathResponse({
  /// Sort order for composite paths.
  final pulumi.Input<String?>? order,

  /// The path for which the indexing behavior applies to. Index paths typically start with root and end with wildcard (/path/*)
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'order': ?order, 'path': ?path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
