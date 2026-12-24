// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Nfs resources.
class const NfsState({
  /// The host IP of the NFS server accessible from the associated VPC.
  final pulumi.Input<String?>? host,

  /// The mount path for accessing the NFS share.
  final pulumi.Input<String?>? mountPath,

  /// A name for the NFS share. Must be lowercase and composed only of numbers, letters, and "-", up to a limit of 64 characters. The name must begin with a letter.
  final pulumi.Input<String?>? name,

  /// The performance tier for the NFS share. Can be `standard` or `high`. Defaults to `high`. Changing this will cause the performance tier to be switched.
  /// &gt; **Note:** You cannot downgrade the performance tier from `high` to `standard` after creation. Upgrades from `standard` to `high` are allowed.
  final pulumi.Input<String?>? performanceTier,

  /// The region where the NFS share will be created.
  final pulumi.Input<String?>? region,

  /// The size of the NFS share in GiB. Minimum size is 50 GiB.
  final pulumi.Input<int?>? size,

  /// The current status of the NFS share.
  final pulumi.Input<String?>? status,
  final pulumi.Input<List<String>?>? tags,

  /// The ID of the VPC where the NFS share will be created.
  final pulumi.Input<String?>? vpcId,

  /// The set of VPC IDs the NFS share is attached to.
  final pulumi.Input<List<String>?>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'mountPath': ?mountPath,
      'name': ?name,
      'performanceTier': ?performanceTier,
      'region': ?region,
      'size': ?size,
      'status': ?status,
      'tags': ?tags,
      'vpcId': ?vpcId,
      'vpcIds': ?vpcIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      performanceTier: pulumi.decodeOptionalInput(
        map['performanceTier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptionalInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
