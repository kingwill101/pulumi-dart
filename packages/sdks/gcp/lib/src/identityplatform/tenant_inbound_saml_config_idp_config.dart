// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tenant_inbound_saml_config_idp_config_idp_certificate.dart';

class const TenantInboundSamlConfigIdpConfig({
  /// The IDP's certificate data to verify the signature in the SAMLResponse issued by the IDP.
  /// Structure is documented below.
  required final pulumi.Input<
    List<TenantInboundSamlConfigIdpConfigIdpCertificate>
  >
  idpCertificates,

  /// Unique identifier for all SAML entities
  required final pulumi.Input<String> idpEntityId,

  /// Indicates if outbounding SAMLRequest should be signed.
  final pulumi.Input<bool?>? signRequest,

  /// URL to send Authentication request to.
  required final pulumi.Input<String> ssoUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idpCertificates':
          pulumi.Input.mapInputValue<
            List<TenantInboundSamlConfigIdpConfigIdpCertificate>,
            List<Map<String, dynamic>>
          >(
            idpCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  TenantInboundSamlConfigIdpConfigIdpCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idpEntityId': idpEntityId,
      'signRequest': ?signRequest,
      'ssoUrl': ssoUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpCertificates: pulumi.decodeInput(
        map['idpCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          TenantInboundSamlConfigIdpConfigIdpCertificate.fromMap,
        ),
      ),
      idpEntityId: pulumi.decodeInput(map['idpEntityId'], pulumi.decodeString),
      signRequest: pulumi.decodeOptionalInput(
        map['signRequest'],
        pulumi.decodeBool,
      ),
      ssoUrl: pulumi.decodeInput(map['ssoUrl'], pulumi.decodeString),
    );
  }
}
