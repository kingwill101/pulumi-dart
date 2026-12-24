// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_config_x509_config_additional_extension.dart';
import 'certificate_config_x509_config_ca_options.dart';
import 'certificate_config_x509_config_key_usage.dart';
import 'certificate_config_x509_config_name_constraints.dart';
import 'certificate_config_x509_config_policy_id.dart';

class const CertificateConfigX509Config({
  /// (Output)
  /// Describes custom X.509 extensions.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateConfigX509ConfigAdditionalExtension>?>?
  additionalExtensions,

  /// (Output)
  /// Describes Online Certificate Status Protocol (OCSP) endpoint addresses that appear in the
  /// "Authority Information Access" extension in the certificate.
  final pulumi.Input<List<String>?>? aiaOcspServers,

  /// (Output)
  /// Describes values that are relevant in a CA certificate.
  /// Structure is documented below.
  final pulumi.Input<CertificateConfigX509ConfigCaOptions?>? caOptions,

  /// (Output)
  /// Indicates the intended use for keys that correspond to a certificate.
  /// Structure is documented below.
  required final pulumi.Input<CertificateConfigX509ConfigKeyUsage> keyUsage,

  /// (Output)
  /// Describes the X.509 name constraints extension.
  /// Structure is documented below.
  final pulumi.Input<CertificateConfigX509ConfigNameConstraints?>?
  nameConstraints,

  /// (Output)
  /// Describes the X.509 certificate policy object identifiers, per https://tools.ietf.org/html/rfc5280#section-4.2.1.4.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateConfigX509ConfigPolicyId>?>? policyIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateConfigX509ConfigAdditionalExtension>,
            List<Map<String, dynamic>>
          >(
            additionalExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateConfigX509ConfigAdditionalExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aiaOcspServers': ?aiaOcspServers,
      'caOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateConfigX509ConfigCaOptions,
            Map<String, dynamic>
          >(caOptions, (value) => value.toMap()),
      'keyUsage':
          pulumi.Input.mapInputValue<
            CertificateConfigX509ConfigKeyUsage,
            Map<String, dynamic>
          >(keyUsage, (value) => value.toMap()),
      'nameConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateConfigX509ConfigNameConstraints,
            Map<String, dynamic>
          >(nameConstraints, (value) => value.toMap()),
      'policyIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateConfigX509ConfigPolicyId>,
            List<Map<String, dynamic>>
          >(
            policyIds,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateConfigX509ConfigPolicyId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExtensions: pulumi.decodeOptionalInput(
        map['additionalExtensions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateConfigX509ConfigAdditionalExtension.fromMap,
        ),
      ),
      aiaOcspServers: pulumi.decodeOptionalInput(
        map['aiaOcspServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      caOptions: pulumi.decodeOptionalObjectInput(
        map['caOptions'],
        CertificateConfigX509ConfigCaOptions.fromMap,
      ),
      keyUsage: pulumi.decodeObjectInput(
        map['keyUsage'],
        CertificateConfigX509ConfigKeyUsage.fromMap,
      ),
      nameConstraints: pulumi.decodeOptionalObjectInput(
        map['nameConstraints'],
        CertificateConfigX509ConfigNameConstraints.fromMap,
      ),
      policyIds: pulumi.decodeOptionalInput(
        map['policyIds'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateConfigX509ConfigPolicyId.fromMap,
        ),
      ),
    );
  }
}
