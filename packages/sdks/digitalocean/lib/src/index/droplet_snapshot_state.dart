// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DropletSnapshot resources.
class const DropletSnapshotState({
  /// The date and time the Droplet snapshot was created.
  final pulumi.Input<String?>? createdAt,

  /// The ID of the Droplet from which the snapshot will be taken.
  final pulumi.Input<String?>? dropletId,

  /// The minimum size in gigabytes required for a Droplet to be created based on this snapshot.
  final pulumi.Input<int?>? minDiskSize,

  /// A name for the Droplet snapshot.
  final pulumi.Input<String?>? name,

  /// A list of DigitalOcean region "slugs" indicating where the droplet snapshot is available.
  final pulumi.Input<List<String>?>? regions,

  /// The billable size of the Droplet snapshot in gigabytes.
  final pulumi.Input<double?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'dropletId': ?dropletId,
      'minDiskSize': ?minDiskSize,
      'name': ?name,
      'regions': ?regions,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dropletId: pulumi.decodeOptionalInput(
        map['dropletId'],
        pulumi.decodeString,
      ),
      minDiskSize: pulumi.decodeOptionalInput(
        map['minDiskSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
    );
  }
}
