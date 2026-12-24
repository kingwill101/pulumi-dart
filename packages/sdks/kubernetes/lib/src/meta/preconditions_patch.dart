// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preconditions must be fulfilled before an operation (update, delete, etc.) is carried out.
class const PreconditionsPatch({
  /// Specifies the target ResourceVersion
  final pulumi.Input<String?>? resourceVersion,

  /// Specifies the target UID.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceVersion': ?resourceVersion, 'uid': ?uid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceVersion: pulumi.decodeOptionalInput(
        map['resourceVersion'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
