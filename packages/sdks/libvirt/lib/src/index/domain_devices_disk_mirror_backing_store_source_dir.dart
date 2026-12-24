// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceDir({
  /// Defines the specific directory path for the backing store source configuration.
  final pulumi.Input<String?>? dir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dir': ?dir};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dir: pulumi.decodeOptionalInput(map['dir'], pulumi.decodeString),
    );
  }
}
