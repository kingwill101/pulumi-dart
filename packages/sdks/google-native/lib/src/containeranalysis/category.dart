// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The category to which the update belongs.
class const Category({
  /// The identifier of the category.
  final pulumi.Input<String?>? categoryId,

  /// The localized name of the category.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'categoryId': ?categoryId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoryId: pulumi.decodeOptionalInput(
        map['categoryId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
