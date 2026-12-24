// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OutboundConnectionLocalDomainInfo({
  /// Name of the local domain.
  required final pulumi.Input<String> domainName,

  /// Account ID of the owner of the local domain.
  required final pulumi.Input<String> ownerId,

  /// Region of the local domain.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ownerId': ownerId,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
