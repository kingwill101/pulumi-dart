// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceNetworkServiceAssociationsItemDnsEntry({
  /// Domain name of the service.
  required final pulumi.Input<String> domainName,

  /// ID of the hosted zone.
  required final pulumi.Input<String> hostedZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'hostedZoneId': hostedZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
