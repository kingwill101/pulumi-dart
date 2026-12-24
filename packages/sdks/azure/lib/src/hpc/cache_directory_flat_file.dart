// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheDirectoryFlatFile({
  /// The URI of the file containing group information (`/etc/group` file format in Unix-like OS).
  required final pulumi.Input<String> groupFileUri,

  /// The URI of the file containing user information (`/etc/passwd` file format in Unix-like OS).
  required final pulumi.Input<String> passwordFileUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupFileUri': groupFileUri,
      'passwordFileUri': passwordFileUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupFileUri: pulumi.decodeInput(
        map['groupFileUri'],
        pulumi.decodeString,
      ),
      passwordFileUri: pulumi.decodeInput(
        map['passwordFileUri'],
        pulumi.decodeString,
      ),
    );
  }
}
