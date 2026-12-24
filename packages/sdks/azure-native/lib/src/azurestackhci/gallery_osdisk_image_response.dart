// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is the OS disk image.
class const GalleryOSDiskImageResponse({
  /// This property indicates the size of the VHD to be created.
  required final pulumi.Input<double> sizeInMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeInMB': sizeInMB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeInMB: pulumi.decodeInput(map['sizeInMB'], pulumi.decodeNumber),
    );
  }
}
