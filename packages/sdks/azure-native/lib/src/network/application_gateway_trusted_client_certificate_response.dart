// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Trusted client certificates of an application gateway.
class const ApplicationGatewayTrustedClientCertificateResponse({
  /// Distinguished name of client certificate issuer.
  required final pulumi.Input<String> clientCertIssuerDN,

  /// Certificate public data.
  final pulumi.Input<String?>? data,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the trusted client certificate that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the trusted client certificate resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// Validated certificate data.
  required final pulumi.Input<String> validatedCertData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertIssuerDN': clientCertIssuerDN,
      'data': ?data,
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
      'validatedCertData': validatedCertData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertIssuerDN: pulumi.decodeInput(
        map['clientCertIssuerDN'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      validatedCertData: pulumi.decodeInput(
        map['validatedCertData'],
        pulumi.decodeString,
      ),
    );
  }
}
