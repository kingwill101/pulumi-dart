// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_idp_certificate_response.dart';

/// The SAML IdP (Identity Provider) configuration when the project acts as the relying party.
class const GoogleCloudIdentitytoolkitAdminV2IdpConfigResponse({
  /// IDP's public keys for verifying signature in the assertions.
  required final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2IdpCertificateResponse>
  >
  idpCertificates,

  /// Unique identifier for all SAML entities.
  required final pulumi.Input<String> idpEntityId,

  /// Indicates if outbounding SAMLRequest should be signed.
  required final pulumi.Input<bool> signRequest,

  /// URL to send Authentication request to.
  required final pulumi.Input<String> ssoUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idpCertificates':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2IdpCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            idpCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2IdpCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idpEntityId': idpEntityId,
      'signRequest': signRequest,
      'ssoUrl': ssoUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpCertificates: pulumi.decodeInput(
        map['idpCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2IdpCertificateResponse.fromMap,
        ),
      ),
      idpEntityId: pulumi.decodeInput(map['idpEntityId'], pulumi.decodeString),
      signRequest: pulumi.decodeInput(map['signRequest'], pulumi.decodeBool),
      ssoUrl: pulumi.decodeInput(map['ssoUrl'], pulumi.decodeString),
    );
  }
}
