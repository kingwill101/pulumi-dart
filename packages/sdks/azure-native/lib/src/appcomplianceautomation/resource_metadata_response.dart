// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Single resource Id's metadata.
class const ResourceMetadataResponse({
  /// Account Id. For example - the AWS account id.
  final pulumi.Input<String?>? accountId,

  /// Resource Id - e.g. "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg1/providers/Microsoft.Compute/virtualMachines/vm1".
  required final pulumi.Input<String> resourceId,

  /// Resource kind.
  final pulumi.Input<String?>? resourceKind,

  /// Resource Origin.
  final pulumi.Input<String?>? resourceOrigin,

  /// Resource type. e.g. "Microsoft.Compute/virtualMachines"
  final pulumi.Input<String?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'resourceId': resourceId,
      'resourceKind': ?resourceKind,
      'resourceOrigin': ?resourceOrigin,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceKind: pulumi.decodeOptionalInput(
        map['resourceKind'],
        pulumi.decodeString,
      ),
      resourceOrigin: pulumi.decodeOptionalInput(
        map['resourceOrigin'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
