// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Library/package information of a Big Data pool powered by Apache Spark
class const LibraryInfo({
  /// Storage blob container name.
  final pulumi.Input<String?>? containerName,

  /// Name of the library.
  final pulumi.Input<String?>? name,

  /// Storage blob path of library.
  final pulumi.Input<String?>? path,

  /// Type of the library.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'name': ?name,
      'path': ?path,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
