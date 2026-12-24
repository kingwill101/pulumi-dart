// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_template_identity_constraints.dart';
import 'certificate_template_passthrough_extensions.dart';
import 'certificate_template_predefined_values.dart';

/// {@template pulumi_certificateauthority_certificate_template_certificate_template_args_doc}
/// The set of arguments for CertificateTemplate.
/// {@endtemplate}
/// {@macro pulumi_certificateauthority_certificate_template_certificate_template_args_doc}
class const CertificateTemplateArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. A human-readable description of scenarios this template is intended for.
  final pulumi.Input<String?>? description,

  /// Optional. Describes constraints on identities that may be appear in Certificates issued using this template. If this is omitted, then this template will not add restrictions on a certificate's identity.
  /// Structure is documented below.
  final pulumi.Input<CertificateTemplateIdentityConstraints?>?
  identityConstraints,

  /// Optional. Labels with user-defined metadata.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource
  required final pulumi.Input<String> location,

  /// Optional. The maximum lifetime allowed for all issued certificates that use this template. If the issuing CaPool's IssuancePolicy specifies a maximum lifetime the minimum of the two durations will be the maximum lifetime for issued. Note that if the issuing CertificateAuthority expires before a Certificate's requested maximum_lifetime, the effective lifetime will be explicitly truncated to match it.
  final pulumi.Input<String?>? maximumLifetime,

  /// The resource name for this CertificateTemplate in the format `projects/*/locations/*/certificateTemplates/*`.
  final pulumi.Input<String?>? name,

  /// Optional. Describes the set of X.509 extensions that may appear in a Certificate issued using this CertificateTemplate. If a certificate request sets extensions that don't appear in the passthrough_extensions, those extensions will be dropped. If the issuing CaPool's IssuancePolicy defines baselineValues that don't appear here, the certificate issuance request will fail. If this is omitted, then this template will not add restrictions on a certificate's X.509 extensions. These constraints do not apply to X.509 extensions set in this CertificateTemplate's predefined_values.
  /// Structure is documented below.
  final pulumi.Input<CertificateTemplatePassthroughExtensions?>?
  passthroughExtensions,

  /// Optional. A set of X.509 values that will be applied to all issued certificates that use this template. If the certificate request includes conflicting values for the same properties, they will be overwritten by the values defined here. If the issuing CaPool's IssuancePolicy defines conflicting baselineValues for the same properties, the certificate issuance request will fail.
  /// Structure is documented below.
  final pulumi.Input<CertificateTemplatePredefinedValues?>? predefinedValues,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'identityConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateTemplateIdentityConstraints,
            Map<String, dynamic>
          >(identityConstraints, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'maximumLifetime': ?maximumLifetime,
      'name': ?name,
      'passthroughExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateTemplatePassthroughExtensions,
            Map<String, dynamic>
          >(passthroughExtensions, (value) => value.toMap()),
      'predefinedValues':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateTemplatePredefinedValues,
            Map<String, dynamic>
          >(predefinedValues, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identityConstraints: pulumi.decodeOptionalObjectInput(
        map['identityConstraints'],
        CertificateTemplateIdentityConstraints.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maximumLifetime: pulumi.decodeOptionalInput(
        map['maximumLifetime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      passthroughExtensions: pulumi.decodeOptionalObjectInput(
        map['passthroughExtensions'],
        CertificateTemplatePassthroughExtensions.fromMap,
      ),
      predefinedValues: pulumi.decodeOptionalObjectInput(
        map['predefinedValues'],
        CertificateTemplatePredefinedValues.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
