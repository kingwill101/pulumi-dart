// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointCustomDomainCdnManagedHttps({
  /// The type of HTTPS certificate. Possible values are `Shared` and `Dedicated`.
  required final pulumi.Input<String> certificateType,

  /// The type of protocol. Possible values are `ServerNameIndication` and `IPBased`.
  required final pulumi.Input<String> protocolType,

  /// The minimum TLS protocol version that is used for HTTPS. Possible values are `TLS10` (representing TLS 1.0/1.1), `TLS12` (representing TLS 1.2) and `None` (representing no minimums). Defaults to `TLS12`.
  ///
  /// &gt; **Note:** Azure Services will require TLS 1.2+ by August 2025, please see this [announcement](https://azure.microsoft.com/en-us/updates/v2/update-retirement-tls1-0-tls1-1-versions-azure-services/) for more.
  final pulumi.Input<String?>? tlsVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateType': certificateType,
      'protocolType': protocolType,
      'tlsVersion': ?tlsVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateType: pulumi.decodeInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      protocolType: pulumi.decodeInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
      tlsVersion: pulumi.decodeOptionalInput(
        map['tlsVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
