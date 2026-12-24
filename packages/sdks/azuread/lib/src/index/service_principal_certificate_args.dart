// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_service_principal_certificate_service_principal_certificate_args_doc}
/// The set of arguments for ServicePrincipalCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_service_principal_certificate_service_principal_certificate_args_doc}
class const ServicePrincipalCertificateArgs({
  /// Specifies the encoding used for the supplied certificate data. Must be one of `pem`, `base64` or `hex`. Defaults to `pem`.
  ///
  /// &gt; **Tip for Azure Key Vault** The `hex` encoding option is useful for consuming certificate data from the azurermKeyVaultCertificate resource.
  final pulumi.Input<String?>? encoding,

  /// The end date until which the certificate is valid, formatted as an RFC3339 date string (e.g. `2018-01-01T01:02:03Z`). Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? endDate,

  /// A relative duration for which the certificate is valid until, for example `240h` (10 days) or `2400h30m`. Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h". Changing this field forces a new resource to be created.
  ///
  /// &gt; One of `endDate` or `endDateRelative` must be set. The maximum duration is determined by Azure AD.
  final pulumi.Input<String?>? endDateRelative,

  /// A UUID used to uniquely identify this certificate. If not specified a UUID will be automatically generated. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? keyId,

  /// The ID of the service principal for which this certificate should be created. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> servicePrincipalId,

  /// The start date from which the certificate is valid, formatted as an RFC3339 date string (e.g. `2018-01-01T01:02:03Z`). If this isn't specified, the value is determined by Azure Active Directory and is usually the start date of the certificate for asymmetric keys, or the current timestamp for symmetric keys. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? startDate,

  /// The type of key/certificate. Must be one of `AsymmetricX509Cert` or `Symmetric`. Changing this fields forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The certificate data, which can be PEM encoded, base64 encoded DER or hexadecimal encoded DER. See also the `encoding` argument.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': ?encoding,
      'endDate': ?endDate,
      'endDateRelative': ?endDateRelative,
      'keyId': ?keyId,
      'servicePrincipalId': servicePrincipalId,
      'startDate': ?startDate,
      'type': ?type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      endDateRelative: pulumi.decodeOptionalInput(
        map['endDateRelative'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
