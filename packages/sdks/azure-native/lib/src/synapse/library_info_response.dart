// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Library/package information of a Big Data pool powered by Apache Spark
class const LibraryInfoResponse({
  /// Storage blob container name.
  final pulumi.Input<String?>? containerName,

  /// Creator Id of the library/package.
  required final pulumi.Input<String> creatorId,

  /// Name of the library.
  final pulumi.Input<String?>? name,

  /// Storage blob path of library.
  final pulumi.Input<String?>? path,

  /// Provisioning status of the library/package.
  required final pulumi.Input<String> provisioningStatus,

  /// Type of the library.
  final pulumi.Input<String?>? type,

  /// The last update time of the library.
  required final pulumi.Input<String> uploadedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'creatorId': creatorId,
      'name': ?name,
      'path': ?path,
      'provisioningStatus': provisioningStatus,
      'type': ?type,
      'uploadedTimestamp': uploadedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      creatorId: pulumi.decodeInput(map['creatorId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      provisioningStatus: pulumi.decodeInput(
        map['provisioningStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uploadedTimestamp: pulumi.decodeInput(
        map['uploadedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
