// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDeviceDefaultProfileFallbackDomain({
  /// A description of the fallback domain, displayed in the client UI.
  final pulumi.Input<String?>? description,

  /// A list of IP addresses to handle domain resolution.
  final pulumi.Input<List<String>?>? dnsServers,

  /// The domain suffix to match when resolving locally.
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dnsServers': ?dnsServers,
      'suffix': ?suffix,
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
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
