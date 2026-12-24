// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcEndpointDnsEntry({
  /// DNS name.
  final pulumi.Input<String?>? dnsName,

  /// ID of the private hosted zone.
  final pulumi.Input<String?>? hostedZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'hostedZoneId': ?hostedZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
