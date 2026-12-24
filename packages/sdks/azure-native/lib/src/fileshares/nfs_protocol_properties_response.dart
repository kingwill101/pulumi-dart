// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties specific to the NFS protocol.
class const NfsProtocolPropertiesResponse({
  /// Root squash defines how root users on clients are mapped to the NFS share.
  final pulumi.Input<String?>? rootSquash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rootSquash': ?rootSquash};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rootSquash: pulumi.decodeOptionalInput(
        map['rootSquash'],
        pulumi.decodeString,
      ),
    );
  }
}
