// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceTemplateNetworkInterfaceAccessConfig({
  /// The IP address that will be 1:1 mapped to the instance's
  /// network ip. If not given, one will be generated.
  required final pulumi.Input<String> natIp,

  /// The [networking tier][network-tier] used for configuring
  /// this instance template. This field can take the following values: PREMIUM or
  /// STANDARD. If this field is not specified, it is assumed to be PREMIUM.
  required final pulumi.Input<String> networkTier,

  /// The DNS domain name for the public PTR record.The DNS domain name for the public PTR record.
  required final pulumi.Input<String> publicPtrDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'natIp': natIp,
      'networkTier': networkTier,
      'publicPtrDomainName': publicPtrDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      natIp: pulumi.decodeInput(map['natIp'], pulumi.decodeString),
      networkTier: pulumi.decodeInput(map['networkTier'], pulumi.decodeString),
      publicPtrDomainName: pulumi.decodeInput(
        map['publicPtrDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
