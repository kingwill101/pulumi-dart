// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainQemuDeprecation({
  /// Sets the deprecation handling mode requested from libvirt for QEMU-specific deprecated behavior.
  final pulumi.Input<String?>? behavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behavior': ?behavior};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeOptionalInput(
        map['behavior'],
        pulumi.decodeString,
      ),
    );
  }
}
