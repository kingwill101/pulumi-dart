// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceFromMachineImageNetworkInterfaceAccessConfig({
  /// The IP address that is be 1:1 mapped to the instance's network ip.
  final pulumi.Input<String?>? natIp,

  /// The networking tier used for configuring this instance. One of PREMIUM or STANDARD.
  final pulumi.Input<String?>? networkTier,

  /// The DNS domain name for the public PTR record.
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
