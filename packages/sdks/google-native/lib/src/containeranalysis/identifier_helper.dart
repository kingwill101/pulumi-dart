// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identifier_helper_field.dart';

/// Helps in identifying the underlying product. This should be treated like a one-of field. Only one field should be set in this proto. This is a workaround because spanner indexes on one-of fields restrict addition and deletion of fields.
class const IdentifierHelper({
  /// The field that is set in the API proto.
  final pulumi.Input<IdentifierHelperField?>? field,

  /// Contains a URI which is vendor-specific. Example: The artifact repository URL of an image.
  final pulumi.Input<String?>? genericUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          ?pulumi.Input.mapOptionalInputValue<IdentifierHelperField, String>(
            field,
            (value) => value.wireValue,
          ),
      'genericUri': ?genericUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeEnumOptionalInput(
        map['field'],
        IdentifierHelperField.fromValue,
      ),
      genericUri: pulumi.decodeOptionalInput(
        map['genericUri'],
        pulumi.decodeString,
      ),
    );
  }
}
