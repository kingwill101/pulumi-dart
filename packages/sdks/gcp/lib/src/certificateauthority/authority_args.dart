// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_config.dart';
import 'authority_key_spec.dart';
import 'authority_subordinate_config.dart';
import 'authority_user_defined_access_urls.dart';

/// {@template pulumi_certificateauthority_authority_authority_args_doc}
/// The set of arguments for Authority.
/// {@endtemplate}
/// {@macro pulumi_certificateauthority_authority_authority_args_doc}
class const AuthorityArgs({
  /// The user provided Resource ID for this Certificate Authority.
  required final pulumi.Input<String> certificateAuthorityId,

  /// The config used to create a self-signed X.509 certificate or CSR.
  /// Structure is documented below.
  required final pulumi.Input<AuthorityConfig> config,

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
  required final pulumi.Input<AuthorityKeySpec> keySpec,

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
  required final pulumi.Input<String> location,

  /// The signed CA certificate issued from the subordinated CA's CSR. This is needed when activating the subordiante CA with a third party issuer.
  final pulumi.Input<String?>? pemCaCertificate,

  /// The name of the CaPool this Certificate Authority belongs to.
  required final pulumi.Input<String> pool,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// If this flag is set, the Certificate Authority will be deleted as soon as
  /// possible without a 30-day grace period where undeletion would have been
  /// allowed. If you proceed, there will be no way to recover this CA.
  /// Use with care. Defaults to `false`.
  final pulumi.Input<bool?>? skipGracePeriod,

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

  /// Custom URLs for accessing content published by this CA, such as the CA certificate and CRLs,
  /// that can be specified by users.
  /// Structure is documented below.
  final pulumi.Input<AuthorityUserDefinedAccessUrls?>? userDefinedAccessUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityId': certificateAuthorityId,
      'config':
          pulumi.Input.mapInputValue<AuthorityConfig, Map<String, dynamic>>(
            config,
            (value) => value.toMap(),
          ),
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'desiredState': ?desiredState,
      'gcsBucket': ?gcsBucket,
      'ignoreActiveCertificatesOnDeletion': ?ignoreActiveCertificatesOnDeletion,
      'keySpec':
          pulumi.Input.mapInputValue<AuthorityKeySpec, Map<String, dynamic>>(
            keySpec,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'lifetime': ?lifetime,
      'location': location,
      'pemCaCertificate': ?pemCaCertificate,
      'pool': pool,
      'project': ?project,
      'skipGracePeriod': ?skipGracePeriod,
      'subordinateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AuthoritySubordinateConfig,
            Map<String, dynamic>
          >(subordinateConfig, (value) => value.toMap()),
      'type': ?type,
      'userDefinedAccessUrls':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityUserDefinedAccessUrls,
            Map<String, dynamic>
          >(userDefinedAccessUrls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityId: pulumi.decodeInput(
        map['certificateAuthorityId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeObjectInput(map['config'], AuthorityConfig.fromMap),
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
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
      ignoreActiveCertificatesOnDeletion: pulumi.decodeOptionalInput(
        map['ignoreActiveCertificatesOnDeletion'],
        pulumi.decodeBool,
      ),
      keySpec: pulumi.decodeObjectInput(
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      pemCaCertificate: pulumi.decodeOptionalInput(
        map['pemCaCertificate'],
        pulumi.decodeString,
      ),
      pool: pulumi.decodeInput(map['pool'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      skipGracePeriod: pulumi.decodeOptionalInput(
        map['skipGracePeriod'],
        pulumi.decodeBool,
      ),
      subordinateConfig: pulumi.decodeOptionalObjectInput(
        map['subordinateConfig'],
        AuthoritySubordinateConfig.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userDefinedAccessUrls: pulumi.decodeOptionalObjectInput(
        map['userDefinedAccessUrls'],
        AuthorityUserDefinedAccessUrls.fromMap,
      ),
    );
  }
}
