// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of domain controller to which SCOM and SQL servers join for AuthN/AuthZ.
class DomainControllerPropertiesResponse {
  /// IP address of DNS server
  final pulumi.Input<String?>? dnsServer;

  /// Fully qualified domain name
  final pulumi.Input<String?>? domainName;

  /// Organizational Unit path in which the SCOM servers will be present
  final pulumi.Input<String?>? ouPath;

  /// Creates a new [DomainControllerPropertiesResponse].
  /// [dnsServer] IP address of DNS server
  /// [domainName] Fully qualified domain name
  /// [ouPath] Organizational Unit path in which the SCOM servers will be present
  new({this.dnsServer, this.domainName, pulumi.Input<String?>? ouPath})
    : ouPath = ouPath ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServer': ?dnsServer,
      'domainName': ?domainName,
      'ouPath': ?ouPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServer: pulumi.decodeOptionalInput(
        map['dnsServer'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      ouPath: pulumi.decodeOptionalInput(map['ouPath'], pulumi.decodeString),
    );
  }
}
