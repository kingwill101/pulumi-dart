// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlContainerIndexingPolicyCompositeIndexIndex({
  /// Order of the index. Possible values are `Ascending` or `Descending`.
  required final pulumi.Input<String> order,

  /// Path for which the indexing behaviour applies to.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'order': order, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
