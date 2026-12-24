// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A grouping of information about the connection to the remote resource.
class const PrivateLinkServiceConnection({
  /// The ID(s) of the group(s) obtained from the remote resource that this private endpoint should connect to. Required on PUT (CreateOrUpdate) requests.
  final pulumi.Input<List<String>?>? groupIds,

  /// The resource id of the private link service. Required on PUT (CreateOrUpdate) requests.
  final pulumi.Input<String?>? privateLinkServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateLinkServiceId': ?privateLinkServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateLinkServiceId: pulumi.decodeOptionalInput(
        map['privateLinkServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
