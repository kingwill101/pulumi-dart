// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrafficManagerProfileDnsConfig({
  /// The relative domain name, this is combined with the domain name used by Traffic Manager to form the FQDN which is exported as documented below. Changing this forces a new resource to be created.
  required final pulumi.Input<String> relativeName,

  /// The TTL value of the Profile used by Local DNS resolvers and clients.
  required final pulumi.Input<int> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'relativeName': relativeName, 'ttl': ttl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relativeName: pulumi.decodeInput(
        map['relativeName'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
