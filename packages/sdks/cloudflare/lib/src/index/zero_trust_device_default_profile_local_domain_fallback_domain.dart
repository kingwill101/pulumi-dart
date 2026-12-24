// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain({
  /// A description of the fallback domain, displayed in the client UI. Null is treated as an empty description.
  final pulumi.Input<String?>? description,

  /// A list of IP addresses to handle domain resolution. Null is treated as an empty list.
  final pulumi.Input<List<String>?>? dnsServers,

  /// The domain suffix to match when resolving locally.
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dnsServers': ?dnsServers,
      'suffix': suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString),
    );
  }
}
