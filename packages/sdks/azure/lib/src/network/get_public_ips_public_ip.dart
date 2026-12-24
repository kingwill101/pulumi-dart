// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPublicIPsPublicIp({
  /// The Domain Name Label of the Public IP Address
  required final pulumi.Input<String> domainNameLabel,

  /// The FQDN of the Public IP Address
  required final pulumi.Input<String> fqdn,

  /// The ID of the Public IP Address
  required final pulumi.Input<String> id,

  /// The IP address of the Public IP Address
  required final pulumi.Input<String> ipAddress,

  /// The Name of the Public IP Address
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': domainNameLabel,
      'fqdn': fqdn,
      'id': id,
      'ipAddress': ipAddress,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
