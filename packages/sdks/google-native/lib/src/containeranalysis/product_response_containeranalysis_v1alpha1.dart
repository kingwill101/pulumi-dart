// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identifier_helper_response.dart';

/// Product contains information about a product and how to uniquely identify it.
class const ProductResponseContaineranalysisV1alpha1({
  /// Helps in identifying the underlying product.
  required final pulumi.Input<IdentifierHelperResponse> identifierHelper,

  /// Name of the product.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifierHelper':
          pulumi.Input.mapInputValue<
            IdentifierHelperResponse,
            Map<String, dynamic>
          >(identifierHelper, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifierHelper: pulumi.decodeObjectInput(
        map['identifierHelper'],
        IdentifierHelperResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
