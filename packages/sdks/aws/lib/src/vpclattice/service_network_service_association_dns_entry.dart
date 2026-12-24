// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNetworkServiceAssociationDnsEntry({
  /// Domain name of the service.
  final pulumi.Input<String?>? domainName,

  /// ID of the hosted zone.
  final pulumi.Input<String?>? hostedZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'hostedZoneId': ?hostedZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
