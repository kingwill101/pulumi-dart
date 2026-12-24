// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_inspection_configuration_certificate.dart';
import 'tls_inspection_configuration_certificate_authority.dart';
import 'tls_inspection_configuration_encryption_configuration.dart';
import 'tls_inspection_configuration_timeouts.dart';
import 'tls_inspection_configuration_tls_inspection_configuration.dart';

/// Input properties used for looking up and filtering TlsInspectionConfiguration resources.
class const TlsInspectionConfigurationState({
  /// ARN of the TLS Inspection Configuration.
  final pulumi.Input<String?>? arn,

  /// Certificate Manager certificate block. See `certificateAuthority` Block below for details.
  final pulumi.Input<List<TlsInspectionConfigurationCertificateAuthority>?>?
  certificateAuthorities,

  /// List of certificate blocks describing certificates associated with the TLS inspection configuration. See `certificates` Block below for details.
  final pulumi.Input<List<TlsInspectionConfigurationCertificate>?>?
  certificates,

  /// Description of the TLS inspection configuration.
  final pulumi.Input<String?>? description,

  /// Encryption configuration block. Detailed below.
  final pulumi.Input<List<TlsInspectionConfigurationEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// Descriptive name of the TLS inspection configuration.
  final pulumi.Input<String?>? name,

  /// Number of firewall policies that use this TLS inspection configuration.
  final pulumi.Input<int?>? numberOfAssociations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<TlsInspectionConfigurationTimeouts?>? timeouts,

  /// TLS inspection configuration block. Detailed below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<TlsInspectionConfigurationTlsInspectionConfiguration?>?
  tlsInspectionConfiguration,

  /// Unique identifier for the TLS inspection configuration.
  final pulumi.Input<String?>? tlsInspectionConfigurationId,

  /// String token used when updating the rule group.
  final pulumi.Input<String?>? updateToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateAuthorities':
          ?pulumi.Input.mapOptionalInputValue<
            List<TlsInspectionConfigurationCertificateAuthority>,
            List<Map<String, dynamic>>
          >(
            certificateAuthorities,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationCertificateAuthority,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<TlsInspectionConfigurationCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'encryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TlsInspectionConfigurationEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'numberOfAssociations': ?numberOfAssociations,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TlsInspectionConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'tlsInspectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TlsInspectionConfigurationTlsInspectionConfiguration,
            Map<String, dynamic>
          >(tlsInspectionConfiguration, (value) => value.toMap()),
      'tlsInspectionConfigurationId': ?tlsInspectionConfigurationId,
      'updateToken': ?updateToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificateAuthorities: pulumi.decodeOptionalInput(
        map['certificateAuthorities'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationCertificateAuthority.fromMap,
        ),
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationCertificate.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfigurations: pulumi.decodeOptionalInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationEncryptionConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numberOfAssociations: pulumi.decodeOptionalInput(
        map['numberOfAssociations'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TlsInspectionConfigurationTimeouts.fromMap,
      ),
      tlsInspectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['tlsInspectionConfiguration'],
        TlsInspectionConfigurationTlsInspectionConfiguration.fromMap,
      ),
      tlsInspectionConfigurationId: pulumi.decodeOptionalInput(
        map['tlsInspectionConfigurationId'],
        pulumi.decodeString,
      ),
      updateToken: pulumi.decodeOptionalInput(
        map['updateToken'],
        pulumi.decodeString,
      ),
    );
  }
}
