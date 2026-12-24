// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemBinaryThreadPool({
  /// Specifies the number of threads in the thread pool for the binary filesystem.
  final pulumi.Input<double?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
    );
  }
}
