// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePersistenceConfigAofConfig({
  /// Optional. The fsync mode.
  /// Possible values:
  /// NEVER
  /// EVERY_SEC
  /// ALWAYS
  final pulumi.Input<String?>? appendFsync,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appendFsync': ?appendFsync};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendFsync: pulumi.decodeOptionalInput(
        map['appendFsync'],
        pulumi.decodeString,
      ),
    );
  }
}
