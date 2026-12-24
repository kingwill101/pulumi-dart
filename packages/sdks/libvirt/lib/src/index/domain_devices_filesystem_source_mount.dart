// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemSourceMount({
  /// Sets the directory used as the mount point for the filesystem source.
  final pulumi.Input<String?>? dir,

  /// Indicates if the mount point is a socket.
  final pulumi.Input<String?>? socket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dir': ?dir, 'socket': ?socket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dir: pulumi.decodeOptionalInput(map['dir'], pulumi.decodeString),
      socket: pulumi.decodeOptionalInput(map['socket'], pulumi.decodeString),
    );
  }
}
