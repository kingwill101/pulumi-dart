// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceConfigurationResourceConfigurationDefinitionDnsResource({
  /// Hostname of the Resource for this configuration.
  required final pulumi.Input<String> domainName,

  /// IP Address type either `IPV4` or `IPV6`
  required final pulumi.Input<String> ipAddressType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ipAddressType': ipAddressType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      ipAddressType: pulumi.decodeInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
    );
  }
}
