// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Product contains information about a product and how to uniquely identify it.
class const ProductResponseContaineranalysisV1beta1({
  /// Contains a URI which is vendor-specific. Example: The artifact repository URL of an image.
  required final pulumi.Input<String> genericUri,

  /// Name of the product.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'genericUri': genericUri, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      genericUri: pulumi.decodeInput(map['genericUri'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
