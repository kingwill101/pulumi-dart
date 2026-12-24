// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage container properties.
class const StorageContainerPropertiesResponse({
  /// Gets or sets the ClusterSharedVolumePath.
  required final pulumi.Input<String> clusterSharedVolumePath,

  /// Gets or sets the Name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSharedVolumePath': clusterSharedVolumePath,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSharedVolumePath: pulumi.decodeInput(
        map['clusterSharedVolumePath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
