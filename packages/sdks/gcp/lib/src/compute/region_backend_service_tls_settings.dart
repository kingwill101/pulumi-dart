// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_backend_service_tls_settings_subject_alt_name.dart';

class const RegionBackendServiceTlsSettings({
  /// Reference to the BackendAuthenticationConfig resource from the networksecurity.googleapis.com namespace.
  /// Can be used in authenticating TLS connections to the backend, as specified by the authenticationMode field.
  /// Can only be specified if authenticationMode is not NONE.
  final pulumi.Input<String?>? authenticationConfig,

  /// The fully-specified SPIFFE ID without the spiffe:// scheme. Must be in the format //&lt;trust_domain&gt;/ns/&lt;namespace&gt;/sa/&lt;subject&gt;.
  /// The load balancer uses certificates and roots of trust provisioned by the Managed Workload Identity system for this identity.
  /// The Trust Domain within the identity must refer to a valid Workload Identity Pool, from which the TrustConfig and CertificateIssuanceConfig are inherited.
  /// If set, you cannot configure sni, subjectAltNames, or authenticationConfig manually.
  final pulumi.Input<String?>? identity,

  /// Server Name Indication - see RFC3546 section 3.1. If set, the load balancer sends this string as the SNI hostname in the
  /// TLS connection to the backend, and requires that this string match a Subject Alternative Name (SAN) in the backend's
  /// server certificate. With a Regional Internet NEG backend, if the SNI is specified here, the load balancer uses it
  /// regardless of whether the Regional Internet NEG is specified with FQDN or IP address and port.
  final pulumi.Input<String?>? sni,

  /// A list of Subject Alternative Names (SANs) that the Load Balancer verifies during a TLS handshake with the backend.
  /// When the server presents its X.509 certificate to the Load Balancer, the Load Balancer inspects the certificate's SAN field,
  /// and requires that at least one SAN match one of the subjectAltNames in the list. This field is limited to 5 entries.
  /// When both sni and subjectAltNames are specified, the load balancer matches the backend certificate's SAN only to
  /// subjectAltNames.
  /// Structure is documented below.
  final pulumi.Input<List<RegionBackendServiceTlsSettingsSubjectAltName>?>?
  subjectAltNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationConfig': ?authenticationConfig,
      'identity': ?identity,
      'sni': ?sni,
      'subjectAltNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionBackendServiceTlsSettingsSubjectAltName>,
            List<Map<String, dynamic>>
          >(
            subjectAltNames,
            (value) =>
                pulumi.Input.encodeList<
                  RegionBackendServiceTlsSettingsSubjectAltName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationConfig: pulumi.decodeOptionalInput(
        map['authenticationConfig'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      sni: pulumi.decodeOptionalInput(map['sni'], pulumi.decodeString),
      subjectAltNames: pulumi.decodeOptionalInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionBackendServiceTlsSettingsSubjectAltName.fromMap,
        ),
      ),
    );
  }
}
