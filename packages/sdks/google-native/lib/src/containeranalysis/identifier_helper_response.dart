// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Helps in identifying the underlying product. This should be treated like a one-of field. Only one field should be set in this proto. This is a workaround because spanner indexes on one-of fields restrict addition and deletion of fields.
class const IdentifierHelperResponse({
  /// The field that is set in the API proto.
  required final pulumi.Input<String> field,

  /// Contains a URI which is vendor-specific. Example: The artifact repository URL of an image.
  required final pulumi.Input<String> genericUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': field, 'genericUri': genericUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      genericUri: pulumi.decodeInput(map['genericUri'], pulumi.decodeString),
    );
  }
}
