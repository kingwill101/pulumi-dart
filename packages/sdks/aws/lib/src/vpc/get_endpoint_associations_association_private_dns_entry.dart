// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointAssociationsAssociationPrivateDnsEntry({
  /// DNS name.
  required final pulumi.Input<String> dnsName,

  /// ID of the private hosted zone.
  required final pulumi.Input<String> hostedZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsName': dnsName, 'hostedZoneId': hostedZoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
