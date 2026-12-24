// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the storage of the tokens if a file system is used.
class const FileSystemTokenStoreResponse({
  /// The directory in which the tokens will be stored.
  final pulumi.Input<String?>? directory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'directory': ?directory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directory: pulumi.decodeOptionalInput(
        map['directory'],
        pulumi.decodeString,
      ),
    );
  }
}
