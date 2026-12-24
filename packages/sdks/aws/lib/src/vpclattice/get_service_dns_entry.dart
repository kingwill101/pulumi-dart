// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDnsEntry({
  /// DNS name for the service.
  required final pulumi.Input<String> domainName,

  /// Hosted zone ID where the DNS name is registered.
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
