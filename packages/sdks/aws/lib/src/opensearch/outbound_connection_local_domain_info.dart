// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class OutboundConnectionLocalDomainInfo {
  /// Name of the local domain.
  final pulumi.Input<String> domainName;
  /// Account ID of the owner of the local domain.
  final pulumi.Input<String> ownerId;
  /// Region of the local domain.
  final pulumi.Input<String> region;

  /// Creates a new [OutboundConnectionLocalDomainInfo].
  /// [domainName] Name of the local domain.
  /// [ownerId] Account ID of the owner of the local domain.
  /// [region] Region of the local domain.
  const OutboundConnectionLocalDomainInfo({
    required this.domainName,
    required this.ownerId,
    required this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ownerId': ownerId,
      'region': region,
    };
  }

  factory OutboundConnectionLocalDomainInfo.fromMap(Map<String, dynamic> map) {
    return OutboundConnectionLocalDomainInfo(
      domainName: pulumi.Input.fromValue(map['domainName'] as String),
      ownerId: pulumi.Input.fromValue(map['ownerId'] as String),
      region: pulumi.Input.fromValue(map['region'] as String),
    );
  }
}
