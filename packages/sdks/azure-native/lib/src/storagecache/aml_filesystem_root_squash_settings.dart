// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AML file system squash settings.
class const AmlFilesystemRootSquashSettings({
  /// Squash mode of the AML file system. 'All': User and Group IDs on files will be squashed to the provided values for all users on non-trusted systems. 'RootOnly': User and Group IDs on files will be squashed to provided values for solely the root user on non-trusted systems. 'None': No squashing of User and Group IDs is performed for any users on any systems.
  final pulumi.Input<dynamic>? mode,

  /// Semicolon separated NID IP Address list(s) to be added to the TrustedSystems.
  final pulumi.Input<String?>? noSquashNidLists,

  /// Group ID to squash to.
  final pulumi.Input<double?>? squashGID,

  /// User ID to squash to.
  final pulumi.Input<double?>? squashUID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'noSquashNidLists': ?noSquashNidLists,
      'squashGID': ?squashGID,
      'squashUID': ?squashUID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      noSquashNidLists: pulumi.decodeOptionalInput(
        map['noSquashNidLists'],
        pulumi.decodeString,
      ),
      squashGID: pulumi.decodeOptionalInput(
        map['squashGID'],
        pulumi.decodeNumber,
      ),
      squashUID: pulumi.decodeOptionalInput(
        map['squashUID'],
        pulumi.decodeNumber,
      ),
    );
  }
}
