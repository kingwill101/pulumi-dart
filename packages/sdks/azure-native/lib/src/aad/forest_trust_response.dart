// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Forest Trust Setting
class const ForestTrustResponse({
  /// Friendly Name
  final pulumi.Input<String?>? friendlyName,

  /// Remote Dns ips
  final pulumi.Input<String?>? remoteDnsIps,

  /// Trust Direction
  final pulumi.Input<String?>? trustDirection,

  /// Trust Password
  final pulumi.Input<String?>? trustPassword,

  /// Trusted Domain FQDN
  final pulumi.Input<String?>? trustedDomainFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendlyName': ?friendlyName,
      'remoteDnsIps': ?remoteDnsIps,
      'trustDirection': ?trustDirection,
      'trustPassword': ?trustPassword,
      'trustedDomainFqdn': ?trustedDomainFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      remoteDnsIps: pulumi.decodeOptionalInput(
        map['remoteDnsIps'],
        pulumi.decodeString,
      ),
      trustDirection: pulumi.decodeOptionalInput(
        map['trustDirection'],
        pulumi.decodeString,
      ),
      trustPassword: pulumi.decodeOptionalInput(
        map['trustPassword'],
        pulumi.decodeString,
      ),
      trustedDomainFqdn: pulumi.decodeOptionalInput(
        map['trustedDomainFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
