// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_access_url.dart';
import 'authority_config.dart';
import 'authority_key_spec.dart';
import 'authority_subordinate_config.dart';
import 'authority_user_defined_access_urls.dart';

/// Input properties used for looking up and filtering Authority resources.
class const AuthorityState({
  /// URLs for accessing content published by this CA, such as the CA certificate and CRLs.
  /// Structure is documented below.
  final pulumi.Input<List<AuthorityAccessUrl>?>? accessUrls,

  /// The user provided Resource ID for this Certificate Authority.
  final pulumi.Input<String?>? certificateAuthorityId,

  /// The config used to create a self-signed X.509 certificate or CSR.
  /// Structure is documented below.
  final pulumi.Input<AuthorityConfig?>? config,

  /// The time at which this CertificateAuthority was created.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine
  /// fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the CertificateAuthority.
  /// When the field is set to true or unset in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the CertificateAuthority will fail.
  /// When the field is set to false, deleting the CertificateAuthority is allowed.
  final pulumi.Input<bool?>? deletionProtection,

  /// Desired state of the CertificateAuthority. Set this field to `STAGED` to create a `STAGED` root CA.
  /// Possible values: ENABLED, DISABLED, STAGED.
  final pulumi.Input<String?>? desiredState,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The name of a Cloud Storage bucket where this CertificateAuthority will publish content,
  /// such as the CA certificate and CRLs. This must be a bucket name, without any prefixes
  /// (such as `gs://`) or suffixes (such as `.googleapis.com`). For example, to use a bucket named
  /// my-bucket, you would simply specify `my-bucket`. If not specified, a managed bucket will be
  /// created.
  final pulumi.Input<String?>? gcsBucket,

  /// This field allows the CA to be deleted even if the CA has active certs. Active certs include both unrevoked and unexpired certs.
  /// Use with care. Defaults to `false`.
  final pulumi.Input<bool?>? ignoreActiveCertificatesOnDeletion,

  /// Used when issuing certificates for this CertificateAuthority. If this CertificateAuthority
  /// is a self-signed CertificateAuthority, this key is also used to sign the self-signed CA
  /// certificate. Otherwise, it is used to sign a CSR.
  /// Structure is documented below.
  final pulumi.Input<AuthorityKeySpec?>? keySpec,

  /// Labels with user-defined metadata.
  /// An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass":
  /// "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The desired lifetime of the CA certificate. Used to create the "notBeforeTime" and
  /// "notAfterTime" fields inside an X.509 certificate. A duration in seconds with up to nine
  /// fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? lifetime,

  /// Location of the CertificateAuthority. A full list of valid locations can be found by
  /// running `gcloud privateca locations list`.
  final pulumi.Input<String?>? location,

  /// The resource name for this CertificateAuthority in the format
  /// projects/*/locations/*/certificateAuthorities/*.
  final pulumi.Input<String?>? name,

  /// The signed CA certificate issued from the subordinated CA's CSR. This is needed when activating the subordiante CA with a third party issuer.
  final pulumi.Input<String?>? pemCaCertificate,

  /// This CertificateAuthority's certificate chain, including the current
  /// CertificateAuthority's certificate. Ordered such that the root issuer is the final
  /// element (consistent with RFC 5246). For a self-signed CA, this will only list the current
  /// CertificateAuthority's certificate.
  final pulumi.Input<List<String>?>? pemCaCertificates,

  /// The name of the CaPool this Certificate Authority belongs to.
  final pulumi.Input<String?>? pool,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// If this flag is set, the Certificate Authority will be deleted as soon as
  /// possible without a 30-day grace period where undeletion would have been
  /// allowed. If you proceed, there will be no way to recover this CA.
  /// Use with care. Defaults to `false`.
  final pulumi.Input<bool?>? skipGracePeriod,

  /// The State for this CertificateAuthority.
  final pulumi.Input<String?>? state,

  /// If this is a subordinate CertificateAuthority, this field will be set
  /// with the subordinate configuration, which describes its issuers.
  /// Structure is documented below.
  final pulumi.Input<AuthoritySubordinateConfig?>? subordinateConfig,

  /// The Type of this CertificateAuthority.
  /// &gt; **Note:** For `SUBORDINATE` Certificate Authorities, they need to
  /// be activated before they can issue certificates.
  /// Default value is `SELF_SIGNED`.
  /// Possible values are: `SELF_SIGNED`, `SUBORDINATE`.
  final pulumi.Input<String?>? type,

  /// The time at which this CertificateAuthority was updated.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine
  /// fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? updateTime,

  /// Custom URLs for accessing content published by this CA, such as the CA certificate and CRLs,
  /// that can be specified by users.
  /// Structure is documented below.
  final pulumi.Input<AuthorityUserDefinedAccessUrls?>? userDefinedAccessUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorityAccessUrl>,
            List<Map<String, dynamic>>
          >(
            accessUrls,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorityAccessUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateAuthorityId': ?certificateAuthorityId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'desiredState': ?desiredState,
      'effectiveLabels': ?effectiveLabels,
      'gcsBucket': ?gcsBucket,
      'ignoreActiveCertificatesOnDeletion': ?ignoreActiveCertificatesOnDeletion,
      'keySpec':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityKeySpec,
            Map<String, dynamic>
          >(keySpec, (value) => value.toMap()),
      'labels': ?labels,
      'lifetime': ?lifetime,
      'location': ?location,
      'name': ?name,
      'pemCaCertificate': ?pemCaCertificate,
      'pemCaCertificates': ?pemCaCertificates,
      'pool': ?pool,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'skipGracePeriod': ?skipGracePeriod,
      'state': ?state,
      'subordinateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AuthoritySubordinateConfig,
            Map<String, dynamic>
          >(subordinateConfig, (value) => value.toMap()),
      'type': ?type,
      'updateTime': ?updateTime,
      'userDefinedAccessUrls':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityUserDefinedAccessUrls,
            Map<String, dynamic>
          >(userDefinedAccessUrls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessUrls: pulumi.decodeOptionalInput(
        map['accessUrls'],
        (value) => pulumi.decodeObjectList(value, AuthorityAccessUrl.fromMap),
      ),
      certificateAuthorityId: pulumi.decodeOptionalInput(
        map['certificateAuthorityId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        AuthorityConfig.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
      ignoreActiveCertificatesOnDeletion: pulumi.decodeOptionalInput(
        map['ignoreActiveCertificatesOnDeletion'],
        pulumi.decodeBool,
      ),
      keySpec: pulumi.decodeOptionalObjectInput(
        map['keySpec'],
        AuthorityKeySpec.fromMap,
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
      pemCaCertificate: pulumi.decodeOptionalInput(
        map['pemCaCertificate'],
        pulumi.decodeString,
      ),
      pemCaCertificates: pulumi.decodeOptionalInput(
        map['pemCaCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pool: pulumi.decodeOptionalInput(map['pool'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      skipGracePeriod: pulumi.decodeOptionalInput(
        map['skipGracePeriod'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subordinateConfig: pulumi.decodeOptionalObjectInput(
        map['subordinateConfig'],
        AuthoritySubordinateConfig.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      userDefinedAccessUrls: pulumi.decodeOptionalObjectInput(
        map['userDefinedAccessUrls'],
        AuthorityUserDefinedAccessUrls.fromMap,
      ),
    );
  }
}
