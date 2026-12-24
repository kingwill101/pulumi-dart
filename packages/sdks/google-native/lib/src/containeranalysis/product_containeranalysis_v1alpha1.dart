// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identifier_helper.dart';

/// Product contains information about a product and how to uniquely identify it.
class const ProductContaineranalysisV1alpha1({
  /// Token that identifies a product so that it can be referred to from other parts in the document. There is no predefined format as long as it uniquely identifies a group in the context of the current document.
  final pulumi.Input<String?>? id,

  /// Helps in identifying the underlying product.
  final pulumi.Input<IdentifierHelper?>? identifierHelper,

  /// Name of the product.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identifierHelper':
          ?pulumi.Input.mapOptionalInputValue<
            IdentifierHelper,
            Map<String, dynamic>
          >(identifierHelper, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identifierHelper: pulumi.decodeOptionalObjectInput(
        map['identifierHelper'],
        IdentifierHelper.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
