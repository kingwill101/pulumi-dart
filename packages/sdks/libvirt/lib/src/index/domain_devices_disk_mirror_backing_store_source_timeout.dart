// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceTimeout({
  /// Specifies the duration in seconds for the timeout configuration in disk mirroring.
  required final pulumi.Input<String> seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'seconds': seconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      seconds: pulumi.decodeInput(map['seconds'], pulumi.decodeString),
    );
  }
}
