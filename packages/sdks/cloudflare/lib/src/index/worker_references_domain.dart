// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerReferencesDomain({
  /// ID of the TLS certificate issued for the custom domain.
  final pulumi.Input<String?>? certificateId,

  /// Full hostname of the custom domain, including the zone name.
  final pulumi.Input<String?>? hostname,

  /// ID of the custom domain.
  final pulumi.Input<String?>? id,

  /// ID of the zone.
  final pulumi.Input<String?>? zoneId,

  /// Name of the zone.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'hostname': ?hostname,
      'id': ?id,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
    );
  }
}
