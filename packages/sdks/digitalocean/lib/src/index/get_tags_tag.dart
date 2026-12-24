// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTagsTag({
  /// A count of the database clusters that the tag is applied to.
  required final pulumi.Input<int> databasesCount,

  /// A count of the Droplets the tag is applied to.
  required final pulumi.Input<int> dropletsCount,

  /// A count of the images that the tag is applied to.
  required final pulumi.Input<int> imagesCount,

  /// The name of the tag.
  required final pulumi.Input<String> name,

  /// A count of the total number of resources that the tag is applied to.
  required final pulumi.Input<int> totalResourceCount,

  /// A count of the volume snapshots that the tag is applied to.
  required final pulumi.Input<int> volumeSnapshotsCount,

  /// A count of the volumes that the tag is applied to.
  required final pulumi.Input<int> volumesCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databasesCount': databasesCount,
      'dropletsCount': dropletsCount,
      'imagesCount': imagesCount,
      'name': name,
      'totalResourceCount': totalResourceCount,
      'volumeSnapshotsCount': volumeSnapshotsCount,
      'volumesCount': volumesCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databasesCount: pulumi.decodeInput(
        map['databasesCount'],
        pulumi.decodeInt,
      ),
      dropletsCount: pulumi.decodeInput(map['dropletsCount'], pulumi.decodeInt),
      imagesCount: pulumi.decodeInput(map['imagesCount'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      totalResourceCount: pulumi.decodeInput(
        map['totalResourceCount'],
        pulumi.decodeInt,
      ),
      volumeSnapshotsCount: pulumi.decodeInput(
        map['volumeSnapshotsCount'],
        pulumi.decodeInt,
      ),
      volumesCount: pulumi.decodeInput(map['volumesCount'], pulumi.decodeInt),
    );
  }
}
