// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The category to which the update belongs.
class const CategoryResponse({
  /// The identifier of the category.
  required final pulumi.Input<String> categoryId,

  /// The localized name of the category.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'categoryId': categoryId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoryId: pulumi.decodeInput(map['categoryId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
