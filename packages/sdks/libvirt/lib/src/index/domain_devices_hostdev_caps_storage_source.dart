// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevCapsStorageSource({
  /// Configures the block storage specific attributes for the host device's storage capabilities.
  required final pulumi.Input<String> block,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'block': block};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(block: pulumi.decodeInput(map['block'], pulumi.decodeString));
  }
}
