// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Tmpfs
class const TmpfsResponse({
  /// The absolute file path where the tmpfs volume is to be mounted.
  final pulumi.Input<String?>? containerPath,

  /// The list of tmpfs volume mount options.
  final pulumi.Input<List<String>?>? mountOptions,

  /// The maximum size (in MiB) of the tmpfs volume.
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': ?containerPath,
      'mountOptions': ?mountOptions,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeOptionalInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
