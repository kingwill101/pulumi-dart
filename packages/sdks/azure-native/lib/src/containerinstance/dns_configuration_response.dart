// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS configuration for the container group.
class const DnsConfigurationResponse({
  /// The DNS servers for the container group.
  required final pulumi.Input<List<String>> nameServers,

  /// The DNS options for the container group.
  final pulumi.Input<String?>? options,

  /// The DNS search domains for hostname lookup in the container group.
  final pulumi.Input<String?>? searchDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameServers': nameServers,
      'options': ?options,
      'searchDomains': ?searchDomains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameServers: pulumi.decodeInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      options: pulumi.decodeOptionalInput(map['options'], pulumi.decodeString),
      searchDomains: pulumi.decodeOptionalInput(
        map['searchDomains'],
        pulumi.decodeString,
      ),
    );
  }
}
