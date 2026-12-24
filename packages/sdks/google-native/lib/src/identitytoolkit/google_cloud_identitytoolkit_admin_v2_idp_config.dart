// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_idp_certificate.dart';

/// The SAML IdP (Identity Provider) configuration when the project acts as the relying party.
class const GoogleCloudIdentitytoolkitAdminV2IdpConfig({
  /// IDP's public keys for verifying signature in the assertions.
  final pulumi.Input<List<GoogleCloudIdentitytoolkitAdminV2IdpCertificate>?>?
  idpCertificates,

  /// Unique identifier for all SAML entities.
  final pulumi.Input<String?>? idpEntityId,

  /// Indicates if outbounding SAMLRequest should be signed.
  final pulumi.Input<bool?>? signRequest,

  /// URL to send Authentication request to.
  final pulumi.Input<String?>? ssoUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idpCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2IdpCertificate>,
            List<Map<String, dynamic>>
          >(
            idpCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2IdpCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idpEntityId': ?idpEntityId,
      'signRequest': ?signRequest,
      'ssoUrl': ?ssoUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpCertificates: pulumi.decodeOptionalInput(
        map['idpCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2IdpCertificate.fromMap,
        ),
      ),
      idpEntityId: pulumi.decodeOptionalInput(
        map['idpEntityId'],
        pulumi.decodeString,
      ),
      signRequest: pulumi.decodeOptionalInput(
        map['signRequest'],
        pulumi.decodeBool,
      ),
      ssoUrl: pulumi.decodeOptionalInput(map['ssoUrl'], pulumi.decodeString),
    );
  }
}
