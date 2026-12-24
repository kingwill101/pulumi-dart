// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemBinaryLock({
  /// Controls flocking for the binary filesystem device's lock settings.
  final pulumi.Input<String?>? flock,

  /// Configures whether the lock for the binary filesystem is POSIX compliant.
  final pulumi.Input<String?>? posix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flock': ?flock, 'posix': ?posix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flock: pulumi.decodeOptionalInput(map['flock'], pulumi.decodeString),
      posix: pulumi.decodeOptionalInput(map['posix'], pulumi.decodeString),
    );
  }
}
