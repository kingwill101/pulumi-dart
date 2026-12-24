// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_access_point_access_policy.dart';

/// Input properties used for looking up and filtering NfsAccessPoint resources.
class const NfsAccessPointState({
  /// Access policy configuration for the access point. See Access Policy below.
  final pulumi.Input<NfsAccessPointAccessPolicy?>? accessPolicy,

  /// The date and time when the access point was created.
  final pulumi.Input<String?>? createdAt,

  /// Whether this is the default access point for the share.
  final pulumi.Input<bool?>? isDefault,

  /// A name for the NFS access point.
  final pulumi.Input<String?>? name,

  /// The export path for the access point.
  final pulumi.Input<String?>? path,

  /// The ID of the NFS share.
  final pulumi.Input<String?>? shareId,

  /// The status of the access point.
  final pulumi.Input<String?>? status,

  /// The date and time when the access point was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The ID of the VPC that can access this access point. The VPC must be attached to the NFS share.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NfsAccessPointAccessPolicy,
            Map<String, dynamic>
          >(accessPolicy, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'isDefault': ?isDefault,
      'name': ?name,
      'path': ?path,
      'shareId': ?shareId,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicy: pulumi.decodeOptionalObjectInput(
        map['accessPolicy'],
        NfsAccessPointAccessPolicy.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
