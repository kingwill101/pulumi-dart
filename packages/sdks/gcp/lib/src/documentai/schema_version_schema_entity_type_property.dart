// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SchemaVersionSchemaEntityTypeProperty({
  /// User defined name for the property.
  final pulumi.Input<String?>? displayName,

  /// Specifies how the entity's value is obtained.
  /// Possible values are: `EXTRACT`, `DERIVE`, `RELAXED_EXTRACT`.
  final pulumi.Input<String?>? method,

  /// The name of the property. Follows the same guidelines as the EntityType name.
  required final pulumi.Input<String> name,

  /// Occurrence type limits the number of instances an entity type appears in the document.
  /// Possible values are: `OPTIONAL_ONCE`, `OPTIONAL_MULTIPLE`, `REQUIRED_ONCE`, `REQUIRED_MULTIPLE`.
  final pulumi.Input<String?>? occurrenceType,

  /// A reference to the value type of the property. This type is subject to the same conventions as the `Entity.base_types` field.
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'method': ?method,
      'name': name,
      'occurrenceType': ?occurrenceType,
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      occurrenceType: pulumi.decodeOptionalInput(
        map['occurrenceType'],
        pulumi.decodeString,
      ),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
