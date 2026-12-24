// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceNetworkInterfaceAccessConfig({
  /// The IP address that will be 1:1 mapped to the instance's
  /// network ip. If not given, one will be generated.
  final pulumi.Input<String?>? natIp,

  /// The service-level to be provided for IPv6 traffic when the
  /// subnet has an external subnet. Only PREMIUM or STANDARD tier is valid for IPv6.
  final pulumi.Input<String?>? networkTier,

  /// The domain name to be used when creating DNSv6
  /// records for the external IPv6 ranges..
  final pulumi.Input<String?>? publicPtrDomainName,

  /// A full or partial URL to a security policy to add to this instance. If this field is set to an empty string it will remove the associated security policy.
  final pulumi.Input<String?>? securityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'natIp': ?natIp,
      'networkTier': ?networkTier,
      'publicPtrDomainName': ?publicPtrDomainName,
      'securityPolicy': ?securityPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      natIp: pulumi.decodeOptionalInput(map['natIp'], pulumi.decodeString),
      networkTier: pulumi.decodeOptionalInput(
        map['networkTier'],
        pulumi.decodeString,
      ),
      publicPtrDomainName: pulumi.decodeOptionalInput(
        map['publicPtrDomainName'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeOptionalInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
