// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessHomeDirectoryMapping({
  /// Logical directory entry that appears to your user.
  required final pulumi.Input<String> entry,

  /// Map target that maps the entry to an actual S3 path.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entry': entry, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entry: pulumi.decodeInput(map['entry'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
