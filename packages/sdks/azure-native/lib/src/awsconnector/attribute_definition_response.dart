// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AttributeDefinition
class const AttributeDefinitionResponse({
  /// A name for the attribute.
  final pulumi.Input<String?>? attributeName,

  /// The data type for the attribute, where:  +   ``S`` - the attribute is of type String  +   ``N`` - the attribute is of type Number  +   ``B`` - the attribute is of type Binary
  final pulumi.Input<String?>? attributeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': ?attributeName,
      'attributeType': ?attributeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeOptionalInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      attributeType: pulumi.decodeOptionalInput(
        map['attributeType'],
        pulumi.decodeString,
      ),
    );
  }
}
