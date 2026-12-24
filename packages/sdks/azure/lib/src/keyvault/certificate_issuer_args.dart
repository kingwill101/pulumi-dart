// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_issuer_admin.dart';

/// {@template pulumi_keyvault_certificate_issuer_certificate_issuer_args_doc}
/// The set of arguments for CertificateIssuer.
/// {@endtemplate}
/// {@macro pulumi_keyvault_certificate_issuer_certificate_issuer_args_doc}
class const CertificateIssuerArgs({
  /// The account number with the third-party Certificate Issuer.
  final pulumi.Input<String?>? accountId,

  /// One or more `admin` blocks as defined below.
  final pulumi.Input<List<CertificateIssuerAdmin>?>? admins,

  /// The ID of the Key Vault in which to create the Certificate Issuer. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,

  /// The name which should be used for this Key Vault Certificate Issuer. Changing this forces a new Key Vault Certificate Issuer to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the organization as provided to the issuer.
  final pulumi.Input<String?>? orgId,

  /// The password associated with the account and organization ID at the third-party Certificate Issuer. If not specified, will not overwrite any previous value.
  final pulumi.Input<String?>? password,

  /// The name of the third-party Certificate Issuer. Possible values are: `DigiCert`, `GlobalSign`, `OneCertV2-PrivateCA`, `OneCertV2-PublicCA` and `SslAdminV2`.
  required final pulumi.Input<String> providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'admins':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateIssuerAdmin>,
            List<Map<String, dynamic>>
          >(
            admins,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateIssuerAdmin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyVaultId': keyVaultId,
      'name': ?name,
      'orgId': ?orgId,
      'password': ?password,
      'providerName': providerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      admins: pulumi.decodeOptionalInput(
        map['admins'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateIssuerAdmin.fromMap),
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
