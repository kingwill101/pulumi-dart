// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an object for the byproducts field in in-toto links. The suggested fields are "stderr", "stdout", and "return-value".
class const ByProductsResponse({
  required final pulumi.Input<Map<String, String>> customValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customValues': customValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customValues: pulumi.decodeInput(
        map['customValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
