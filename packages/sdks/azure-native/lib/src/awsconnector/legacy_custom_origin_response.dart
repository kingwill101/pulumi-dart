// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LegacyCustomOrigin
class LegacyCustomOriginResponse {
  /// Property dnsName
  final pulumi.Input<String?>? dnsName;

  /// Property httpPort
  final pulumi.Input<int?>? httpPort;

  /// Property httpsPort
  final pulumi.Input<int?>? httpsPort;

  /// Property originProtocolPolicy
  final pulumi.Input<String?>? originProtocolPolicy;

  /// Property originSSLProtocols
  final pulumi.Input<List<String>?>? originSSLProtocols;

  /// Creates a new [LegacyCustomOriginResponse].
  /// [dnsName] Property dnsName
  /// [httpPort] Property httpPort
  /// [httpsPort] Property httpsPort
  /// [originProtocolPolicy] Property originProtocolPolicy
  /// [originSSLProtocols] Property originSSLProtocols
  new({
    this.dnsName,
    pulumi.Input<int?>? httpPort,
    pulumi.Input<int?>? httpsPort,
    this.originProtocolPolicy,
    this.originSSLProtocols,
  }) : httpPort = httpPort ?? pulumi.Input.fromValue(80),
       httpsPort = httpsPort ?? pulumi.Input.fromValue(443);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'originProtocolPolicy': ?originProtocolPolicy,
      'originSSLProtocols': ?originSSLProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      originProtocolPolicy: pulumi.decodeOptionalInput(
        map['originProtocolPolicy'],
        pulumi.decodeString,
      ),
      originSSLProtocols: pulumi.decodeOptionalInput(
        map['originSSLProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
