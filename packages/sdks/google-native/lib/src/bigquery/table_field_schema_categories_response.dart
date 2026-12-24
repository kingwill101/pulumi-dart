// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Optional] The categories attached to this field, used for field-level access control.
class const TableFieldSchemaCategoriesResponse({
  /// A list of category resource names. For example, "projects/1/taxonomies/2/categories/3". At most 5 categories are allowed.
  required final pulumi.Input<List<String>> names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'names': names};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
