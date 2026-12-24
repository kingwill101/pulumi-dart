// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReadahead({
  /// Configures the size of data that should be prefetched when reading from the network block device.
  required final pulumi.Input<String> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(size: pulumi.decodeInput(map['size'], pulumi.decodeString));
  }
}
