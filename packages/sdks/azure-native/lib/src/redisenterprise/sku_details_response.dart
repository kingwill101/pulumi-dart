// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of a Redis Enterprise cluster SKU.
class const SkuDetailsResponse({
  /// The name of the SKU.
  required final pulumi.Input<String> name,

  /// The cache size in GB.
  required final pulumi.Input<double> sizeInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'sizeInGB': sizeInGB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sizeInGB: pulumi.decodeInput(map['sizeInGB'], pulumi.decodeNumber),
    );
  }
}
