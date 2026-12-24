// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Partner region information for the failover group.
class const PartnerRegionInfoResponse({
  /// Geo location of the partner managed instances.
  final pulumi.Input<String?>? location,

  /// Replication role of the partner managed instances.
  required final pulumi.Input<String> replicationRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'replicationRole': replicationRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      replicationRole: pulumi.decodeInput(
        map['replicationRole'],
        pulumi.decodeString,
      ),
    );
  }
}
