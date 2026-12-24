// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Bgp configuration of cache node
class const BgpConfigurationResponse({
  /// Asn to ip address mapping
  final pulumi.Input<String?>? asnToIpAddressMapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'asnToIpAddressMapping': ?asnToIpAddressMapping};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asnToIpAddressMapping: pulumi.decodeOptionalInput(
        map['asnToIpAddressMapping'],
        pulumi.decodeString,
      ),
    );
  }
}
