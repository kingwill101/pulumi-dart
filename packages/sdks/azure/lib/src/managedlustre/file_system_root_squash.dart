// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileSystemRootSquash({
  /// Squash mode of the AML file system. Possible values are `RootOnly`, and `All`.
  required final pulumi.Input<String> mode,

  /// NID IP Address list(s) to be added to the TrustedSystems, separated by semicolons.
  required final pulumi.Input<String> noSquashNids,

  /// The GID to be used for the root squash. Defaults to `0`.
  final pulumi.Input<int?>? squashGid,

  /// The UID to be used for the root squash. Defaults to `0`.
  final pulumi.Input<int?>? squashUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': mode,
      'noSquashNids': noSquashNids,
      'squashGid': ?squashGid,
      'squashUid': ?squashUid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      noSquashNids: pulumi.decodeInput(
        map['noSquashNids'],
        pulumi.decodeString,
      ),
      squashGid: pulumi.decodeOptionalInput(map['squashGid'], pulumi.decodeInt),
      squashUid: pulumi.decodeOptionalInput(map['squashUid'], pulumi.decodeInt),
    );
  }
}
