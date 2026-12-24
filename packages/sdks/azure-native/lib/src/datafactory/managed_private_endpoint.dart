// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a managed private endpoint
class const ManagedPrivateEndpoint({
  /// Fully qualified domain names
  final pulumi.Input<List<String>?>? fqdns,

  /// The groupId to which the managed private endpoint is created
  final pulumi.Input<String?>? groupId,

  /// The ARM resource ID of the resource to which the managed private endpoint is created
  final pulumi.Input<String?>? privateLinkResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdns': ?fqdns,
      'groupId': ?groupId,
      'privateLinkResourceId': ?privateLinkResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
