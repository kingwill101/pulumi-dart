// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration used for Private Service Connect connections. Used when Infrastructure is PSC.
class const PscConfig({
  /// Optional. Max number of PSC connections for this policy.
  final pulumi.Input<String?>? limit,

  /// The resource paths of subnetworks to use for IP address management. Example: projects/{projectNumOrId}/regions/{region}/subnetworks/{resourceId}.
  final pulumi.Input<List<String>?>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limit': ?limit, 'subnetworks': ?subnetworks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeString),
      subnetworks: pulumi.decodeOptionalInput(
        map['subnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
