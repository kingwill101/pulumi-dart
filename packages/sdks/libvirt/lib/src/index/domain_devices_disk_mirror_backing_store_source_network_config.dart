// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkConfig({
  /// Specifies a file for loading additional network configuration in the backing store source.
  required final pulumi.Input<String> file,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'file': file};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(file: pulumi.decodeInput(map['file'], pulumi.decodeString));
  }
}
