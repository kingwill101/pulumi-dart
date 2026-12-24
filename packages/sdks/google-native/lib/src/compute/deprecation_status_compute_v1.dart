// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deprecation_status_state_compute_v1.dart';

/// Deprecation status for a public resource.
class const DeprecationStatusComputeV1({
  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DELETED. This is only informational and the status will not change unless the client explicitly changes it.
  final pulumi.Input<String?>? deleted,

  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DEPRECATED. This is only informational and the status will not change unless the client explicitly changes it.
  final pulumi.Input<String?>? deprecated,

  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to OBSOLETE. This is only informational and the status will not change unless the client explicitly changes it.
  final pulumi.Input<String?>? obsolete,

  /// The URL of the suggested replacement for a deprecated resource. The suggested replacement resource must be the same kind of resource as the deprecated resource.
  final pulumi.Input<String?>? replacement,

  /// The deprecation state of this resource. This can be ACTIVE, DEPRECATED, OBSOLETE, or DELETED. Operations which communicate the end of life date for an image, can use ACTIVE. Operations which create a new resource using a DEPRECATED resource will return successfully, but with a warning indicating the deprecated resource and recommending its replacement. Operations which use OBSOLETE or DELETED resources will be rejected and result in an error.
  final pulumi.Input<DeprecationStatusStateComputeV1?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': ?deleted,
      'deprecated': ?deprecated,
      'obsolete': ?obsolete,
      'replacement': ?replacement,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            DeprecationStatusStateComputeV1,
            String
          >(state, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeOptionalInput(map['deleted'], pulumi.decodeString),
      deprecated: pulumi.decodeOptionalInput(
        map['deprecated'],
        pulumi.decodeString,
      ),
      obsolete: pulumi.decodeOptionalInput(
        map['obsolete'],
        pulumi.decodeString,
      ),
      replacement: pulumi.decodeOptionalInput(
        map['replacement'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        DeprecationStatusStateComputeV1.fromValue,
      ),
    );
  }
}
