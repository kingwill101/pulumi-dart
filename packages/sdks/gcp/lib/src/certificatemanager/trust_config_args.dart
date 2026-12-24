// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_config_allowlisted_certificate.dart';
import 'trust_config_trust_store.dart';

/// {@template pulumi_certificatemanager_trust_config_trust_config_args_doc}
/// The set of arguments for TrustConfig.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_trust_config_trust_config_args_doc}
class const TrustConfigArgs({
  /// Allowlisted PEM-encoded certificates. A certificate matching an allowlisted certificate is always considered valid as long as
  /// the certificate is parseable, proof of private key possession is established, and constraints on the certificate's SAN field are met.
  /// Structure is documented below.
  final pulumi.Input<List<TrustConfigAllowlistedCertificate>?>?
  allowlistedCertificates,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// One or more paragraphs of text description of a trust config.
  final pulumi.Input<String?>? description,

  /// Set of label tags associated with the trust config.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The trust config location.
  required final pulumi.Input<String> location,

  /// A user-defined name of the trust config. Trust config names must be unique globally.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Set of trust stores to perform validation against.
  /// This field is supported when TrustConfig is configured with Load Balancers, currently not supported for SPIFFE certificate validation.
  /// Structure is documented below.
  final pulumi.Input<List<TrustConfigTrustStore>?>? trustStores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlistedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustConfigAllowlistedCertificate>,
            List<Map<String, dynamic>>
          >(
            allowlistedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  TrustConfigAllowlistedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'project': ?project,
      'trustStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustConfigTrustStore>,
            List<Map<String, dynamic>>
          >(
            trustStores,
            (value) =>
                pulumi.Input.encodeList<
                  TrustConfigTrustStore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlistedCertificates: pulumi.decodeOptionalInput(
        map['allowlistedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          TrustConfigAllowlistedCertificate.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      trustStores: pulumi.decodeOptionalInput(
        map['trustStores'],
        (value) =>
            pulumi.decodeObjectList(value, TrustConfigTrustStore.fromMap),
      ),
    );
  }
}
