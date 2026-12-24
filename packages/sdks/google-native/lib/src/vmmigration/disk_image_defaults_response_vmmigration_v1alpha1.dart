// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains details about the image source used to create the disk.
class const DiskImageDefaultsResponseVmmigrationV1alpha1({
  /// The Image resource used when creating the disk.
  required final pulumi.Input<String> sourceImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceImage': sourceImage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceImage: pulumi.decodeInput(map['sourceImage'], pulumi.decodeString),
    );
  }
}
