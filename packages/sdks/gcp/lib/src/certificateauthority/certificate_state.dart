// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_description.dart';
import 'certificate_config.dart';
import 'certificate_revocation_detail.dart';

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// The Certificate Authority ID that should issue the certificate. For example, to issue a Certificate from
  /// a Certificate Authority with resource name `projects/my-project/locations/us-central1/caPools/my-pool/certificateAuthorities/my-ca`,
  /// argument `pool` should be set to `projects/my-project/locations/us-central1/caPools/my-pool`, argument `certificateAuthority`
  /// should be set to `my-ca`.
  final pulumi.Input<String?>? certificateAuthority,

  /// Output only. Details regarding the revocation of this Certificate. This Certificate is considered revoked if and only if this field is present.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateCertificateDescription>?>?
  certificateDescriptions,

  /// The resource name for a CertificateTemplate used to issue this certificate,
  /// in the format `projects/*/locations/*/certificateTemplates/*`. If this is specified,
  /// the caller must have the necessary permission to use this template. If this is
  /// omitted, no template will be used. This template must be in the same location
  /// as the Certificate.
  final pulumi.Input<String?>? certificateTemplate,

  /// The config used to create a self-signed X.509 certificate or CSR.
  /// Structure is documented below.
  final pulumi.Input<CertificateConfig?>? config,

  /// The time that this resource was created on the server.
  /// This is in RFC3339 text format.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The resource name of the issuing CertificateAuthority in the format `projects/*/locations/*/caPools/*/certificateAuthorities/*`.
  final pulumi.Input<String?>? issuerCertificateAuthority,

  /// Labels with user-defined metadata to apply to this resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The desired lifetime of the CA certificate. Used to create the "notBeforeTime" and
  /// "notAfterTime" fields inside an X.509 certificate. A duration in seconds with up to nine
  /// fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? lifetime,

  /// Location of the Certificate. A full list of valid locations can be found by
  /// running `gcloud privateca locations list`.
  final pulumi.Input<String?>? location,

  /// The name for this Certificate.
  final pulumi.Input<String?>? name,

  /// Output only. The pem-encoded, signed X.509 certificate.
  final pulumi.Input<String?>? pemCertificate,

  /// The chain that may be used to verify the X.509 certificate. Expected to be in issuer-to-root order according to RFC 5246.
  final pulumi.Input<List<String>?>? pemCertificateChains,

  /// Immutable. A pem-encoded X.509 certificate signing request (CSR).
  final pulumi.Input<String?>? pemCsr,

  /// The name of the CaPool this Certificate belongs to.
  final pulumi.Input<String?>? pool,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The requested notBeforeTime of this Certificate. This field may only be set
  /// if the allowRequesterSpecifiedNotBeforeTime field is set to true for the
  /// issuing CaPool.
  final pulumi.Input<String?>? requestedNotBeforeTime,

  /// Output only. Details regarding the revocation of this Certificate. This Certificate is
  /// considered revoked if and only if this field is present.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateRevocationDetail>?>? revocationDetails,

  /// Output only. The time at which this CertificateAuthority was updated.
  /// This is in RFC3339 text format.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'certificateDescriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescription>,
            List<Map<String, dynamic>>
          >(
            certificateDescriptions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateTemplate': ?certificateTemplate,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'issuerCertificateAuthority': ?issuerCertificateAuthority,
      'labels': ?labels,
      'lifetime': ?lifetime,
      'location': ?location,
      'name': ?name,
      'pemCertificate': ?pemCertificate,
      'pemCertificateChains': ?pemCertificateChains,
      'pemCsr': ?pemCsr,
      'pool': ?pool,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'requestedNotBeforeTime': ?requestedNotBeforeTime,
      'revocationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateRevocationDetail>,
            List<Map<String, dynamic>>
          >(
            revocationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateRevocationDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      certificateDescriptions: pulumi.decodeOptionalInput(
        map['certificateDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescription.fromMap,
        ),
      ),
      certificateTemplate: pulumi.decodeOptionalInput(
        map['certificateTemplate'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        CertificateConfig.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      issuerCertificateAuthority: pulumi.decodeOptionalInput(
        map['issuerCertificateAuthority'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeOptionalInput(
        map['lifetime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pemCertificate: pulumi.decodeOptionalInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
      pemCertificateChains: pulumi.decodeOptionalInput(
        map['pemCertificateChains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pemCsr: pulumi.decodeOptionalInput(map['pemCsr'], pulumi.decodeString),
      pool: pulumi.decodeOptionalInput(map['pool'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requestedNotBeforeTime: pulumi.decodeOptionalInput(
        map['requestedNotBeforeTime'],
        pulumi.decodeString,
      ),
      revocationDetails: pulumi.decodeOptionalInput(
        map['revocationDetails'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateRevocationDetail.fromMap),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
