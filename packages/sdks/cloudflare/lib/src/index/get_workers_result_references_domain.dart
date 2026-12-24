// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersResultReferencesDomain({
  /// ID of the TLS certificate issued for the custom domain.
  required final pulumi.Input<String> certificateId,

  /// Full hostname of the custom domain, including the zone name.
  required final pulumi.Input<String> hostname,

  /// ID of the custom domain.
  required final pulumi.Input<String> id,

  /// ID of the zone.
  required final pulumi.Input<String> zoneId,

  /// Name of the zone.
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': certificateId,
      'hostname': hostname,
      'id': id,
      'zoneId': zoneId,
      'zoneName': zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
    );
  }
}
