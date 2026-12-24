// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'self_signed_cert_subject.dart';

/// Input properties used for looking up and filtering SelfSignedCert resources.
class const SelfSignedCertState({
  /// List of key usages allowed for the issued certificate. Values are defined in [RFC 5280](https://datatracker.ietf.org/doc/html/rfc5280) and combine flags defined by both [Key Usages](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.3) and [Extended Key Usages](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.12). Accepted values: `anyExtended`, `certSigning`, `clientAuth`, `codeSigning`, `contentCommitment`, `crlSigning`, `dataEncipherment`, `decipherOnly`, `digitalSignature`, `emailProtection`, `encipherOnly`, `ipsecEndSystem`, `ipsecTunnel`, `ipsecUser`, `keyAgreement`, `keyEncipherment`, `microsoftCommercialCodeSigning`, `microsoftKernelCodeSigning`, `microsoftServerGatedCrypto`, `netscapeServerGatedCrypto`, `ocspSigning`, `serverAuth`, `timestamping`.
  final pulumi.Input<List<String>?>? allowedUses,

  /// Certificate data in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format. **NOTE**: the [underlying](https://pkg.go.dev/encoding/pem#Encode) [libraries](https://pkg.go.dev/golang.org/x/crypto/ssh#MarshalAuthorizedKey) that generate this value append a `\n` at the end of the PEM. In case this disrupts your use case, we recommend using [`trimspace()`](https://www.terraform.io/language/functions/trimspace).
  final pulumi.Input<String?>? certPem,

  /// List of DNS names for which a certificate is being requested (i.e. certificate subjects).
  final pulumi.Input<List<String>?>? dnsNames,

  /// The resource will consider the certificate to have expired the given number of hours before its actual expiry time. This can be useful to deploy an updated certificate in advance of the expiration of the current certificate. However, the old certificate remains valid until its true expiration time, since this resource does not (and cannot) support certificate revocation. Also, this advance update can only be performed should the Terraform configuration be applied during the early renewal period. (default: `0`)
  final pulumi.Input<int?>? earlyRenewalHours,

  /// List of IP addresses for which a certificate is being requested (i.e. certificate subjects).
  final pulumi.Input<List<String>?>? ipAddresses,

  /// Is the generated certificate representing a Certificate Authority (CA) (default: `false`).
  final pulumi.Input<bool?>? isCaCertificate,

  /// Name of the algorithm used when generating the private key provided in `privateKeyPem`.
  final pulumi.Input<String?>? keyAlgorithm,

  /// Maximum number of intermediate certificates that may follow this certificate in a valid certification path. If `isCaCertificate` is `false`, this value is ignored.
  final pulumi.Input<int?>? maxPathLength,

  /// Private key in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format, that the certificate will belong to. This can be read from a separate file using the [`file`](https://www.terraform.io/language/functions/file) interpolation function. Exactly one of `privateKeyPem` or `privateKeyPemWo` must be set.
  final pulumi.Input<String?>? privateKeyPem,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Write-only private key in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format, that the certificate will belong to. Unlike `privateKeyPem`, the value provided here is never persisted to Terraform state. Requires `privateKeyPemWoVersion` to be set, and exactly one of `privateKeyPem` or `privateKeyPemWo` must be set.
  final pulumi.Input<String?>? privateKeyPemWo,

  /// The version of the `privateKeyPemWo` write-only private key. Because the write-only key is not stored in state, this version is the only signal the provider has that the key changed: increment it to force the certificate to be re-issued when rotating the key.
  final pulumi.Input<int?>? privateKeyPemWoVersion,

  /// Is the certificate either expired (i.e. beyond the `validityPeriodHours`) or ready for an early renewal (i.e. within the `earlyRenewalHours`)?
  final pulumi.Input<bool?>? readyForRenewal,

  /// Should the generated certificate include an [authority key identifier](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.1): for self-signed certificates this is the same value as the [subject key identifier](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.2) (default: `false`).
  final pulumi.Input<bool?>? setAuthorityKeyId,

  /// Should the generated certificate include a [subject key identifier](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.2) (default: `false`).
  final pulumi.Input<bool?>? setSubjectKeyId,

  /// The subject for which a certificate is being requested. The acceptable arguments are all optional and their naming is based upon [Issuer Distinguished Names (RFC5280)](https://tools.ietf.org/html/rfc5280#section-4.1.2.4) section.
  final pulumi.Input<SelfSignedCertSubject?>? subject,

  /// List of URIs for which a certificate is being requested (i.e. certificate subjects).
  final pulumi.Input<List<String>?>? uris,

  /// The time until which the certificate is invalid, expressed as an [RFC3339](https://tools.ietf.org/html/rfc3339) timestamp.
  final pulumi.Input<String?>? validityEndTime,

  /// Number of hours, after initial issuing, that the certificate will remain valid for.
  final pulumi.Input<int?>? validityPeriodHours,

  /// The time after which the certificate is valid, expressed as an [RFC3339](https://tools.ietf.org/html/rfc3339) timestamp.
  final pulumi.Input<String?>? validityStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedUses': ?allowedUses,
      'certPem': ?certPem,
      'dnsNames': ?dnsNames,
      'earlyRenewalHours': ?earlyRenewalHours,
      'ipAddresses': ?ipAddresses,
      'isCaCertificate': ?isCaCertificate,
      'keyAlgorithm': ?keyAlgorithm,
      'maxPathLength': ?maxPathLength,
      'privateKeyPem': ?privateKeyPem,
      'privateKeyPemWo': ?privateKeyPemWo,
      'privateKeyPemWoVersion': ?privateKeyPemWoVersion,
      'readyForRenewal': ?readyForRenewal,
      'setAuthorityKeyId': ?setAuthorityKeyId,
      'setSubjectKeyId': ?setSubjectKeyId,
      'subject':
          ?pulumi.Input.mapOptionalInputValue<
            SelfSignedCertSubject,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
      'uris': ?uris,
      'validityEndTime': ?validityEndTime,
      'validityPeriodHours': ?validityPeriodHours,
      'validityStartTime': ?validityStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedUses: pulumi.decodeOptionalInput(
        map['allowedUses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certPem: pulumi.decodeOptionalInput(map['certPem'], pulumi.decodeString),
      dnsNames: pulumi.decodeOptionalInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      earlyRenewalHours: pulumi.decodeOptionalInput(
        map['earlyRenewalHours'],
        pulumi.decodeInt,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isCaCertificate: pulumi.decodeOptionalInput(
        map['isCaCertificate'],
        pulumi.decodeBool,
      ),
      keyAlgorithm: pulumi.decodeOptionalInput(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      maxPathLength: pulumi.decodeOptionalInput(
        map['maxPathLength'],
        pulumi.decodeInt,
      ),
      privateKeyPem: pulumi.decodeOptionalInput(
        map['privateKeyPem'],
        pulumi.decodeString,
      ),
      privateKeyPemWo: pulumi.decodeOptionalInput(
        map['privateKeyPemWo'],
        pulumi.decodeString,
      ),
      privateKeyPemWoVersion: pulumi.decodeOptionalInput(
        map['privateKeyPemWoVersion'],
        pulumi.decodeInt,
      ),
      readyForRenewal: pulumi.decodeOptionalInput(
        map['readyForRenewal'],
        pulumi.decodeBool,
      ),
      setAuthorityKeyId: pulumi.decodeOptionalInput(
        map['setAuthorityKeyId'],
        pulumi.decodeBool,
      ),
      setSubjectKeyId: pulumi.decodeOptionalInput(
        map['setSubjectKeyId'],
        pulumi.decodeBool,
      ),
      subject: pulumi.decodeOptionalObjectInput(
        map['subject'],
        SelfSignedCertSubject.fromMap,
      ),
      uris: pulumi.decodeOptionalInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validityEndTime: pulumi.decodeOptionalInput(
        map['validityEndTime'],
        pulumi.decodeString,
      ),
      validityPeriodHours: pulumi.decodeOptionalInput(
        map['validityPeriodHours'],
        pulumi.decodeInt,
      ),
      validityStartTime: pulumi.decodeOptionalInput(
        map['validityStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
