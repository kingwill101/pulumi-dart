// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetCreateRequestDataPath({
  /// The datastore name.
  final pulumi.Input<String?>? datastoreName,

  /// Path within the datastore.
  final pulumi.Input<String?>? relativePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastoreName': ?datastoreName,
      'relativePath': ?relativePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreName: pulumi.decodeOptionalInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
    );
  }
}
