// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemSourceBlock({
  /// Sets the block device path for the filesystem source.
  required final pulumi.Input<String> dev,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dev': dev};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(dev: pulumi.decodeInput(map['dev'], pulumi.decodeString));
  }
}
