// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An individual conflict error.
class const CatalogConflictErrorResponse({
  /// Name of the conflicting catalog item.
  required final pulumi.Input<String> name,

  /// The path of the file that has a conflicting name.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
