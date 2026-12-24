// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStoragePoolTypesDeprecated({
  /// (Output)
  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DELETED.
  /// This is only informational and the status will not change unless the client explicitly changes it.
  required final pulumi.Input<String> deleted,

  /// (Output)
  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DEPRECATED.
  /// This is only informational and the status will not change unless the client explicitly changes it.
  required final pulumi.Input<String> deprecated,

  /// (Output)
  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to OBSOLETE.
  /// This is only informational and the status will not change unless the client explicitly changes it.
  required final pulumi.Input<String> obsolete,

  /// (Output)
  /// The URL of the suggested replacement for a deprecated resource.
  /// The suggested replacement resource must be the same kind of resource as the deprecated resource.
  required final pulumi.Input<String> replacement,

  /// (Output)
  /// The deprecation state of this resource. This can be ACTIVE, DEPRECATED, OBSOLETE, or DELETED.
  /// Operations which communicate the end of life date for an image, can use ACTIVE.
  /// Operations which create a new resource using a DEPRECATED resource will return successfully,
  /// but with a warning indicating the deprecated resource and recommending its replacement.
  /// Operations which use OBSOLETE or DELETED resources will be rejected and result in an error.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': deleted,
      'deprecated': deprecated,
      'obsolete': obsolete,
      'replacement': replacement,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeInput(map['deleted'], pulumi.decodeString),
      deprecated: pulumi.decodeInput(map['deprecated'], pulumi.decodeString),
      obsolete: pulumi.decodeInput(map['obsolete'], pulumi.decodeString),
      replacement: pulumi.decodeInput(map['replacement'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
