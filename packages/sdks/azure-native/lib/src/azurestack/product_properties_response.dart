// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional properties of the product
class const ProductPropertiesResponse({
  /// The version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
