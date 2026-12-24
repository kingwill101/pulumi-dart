// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_config_x509_config_additional_extension.dart';
import 'authority_config_x509_config_ca_options.dart';
import 'authority_config_x509_config_key_usage.dart';
import 'authority_config_x509_config_name_constraints.dart';
import 'authority_config_x509_config_policy_id.dart';

class const AuthorityConfigX509Config({
  /// Specifies an X.509 extension, which may be used in different parts of X.509 objects like certificates, CSRs, and CRLs.
  final pulumi.Input<List<AuthorityConfigX509ConfigAdditionalExtension>?>?
  additionalExtensions,

  /// Describes Online Certificate Status Protocol (OCSP) endpoint addresses that appear in the
  /// "Authority Information Access" extension in the certificate.
  final pulumi.Input<List<String>?>? aiaOcspServers,

  /// Describes values that are relevant in a CA certificate.
  required final pulumi.Input<AuthorityConfigX509ConfigCaOptions> caOptions,

  /// Indicates the intended use for keys that correspond to a certificate.
  required final pulumi.Input<AuthorityConfigX509ConfigKeyUsage> keyUsage,

  /// Describes the X.509 name constraints extension.
  final pulumi.Input<AuthorityConfigX509ConfigNameConstraints?>?
  nameConstraints,

  /// Describes the X.509 certificate policy object identifiers, per https://tools.ietf.org/html/rfc5280#section-4.2.1.4.
  final pulumi.Input<List<AuthorityConfigX509ConfigPolicyId>?>? policyIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorityConfigX509ConfigAdditionalExtension>,
            List<Map<String, dynamic>>
          >(
            additionalExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorityConfigX509ConfigAdditionalExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aiaOcspServers': ?aiaOcspServers,
      'caOptions':
          pulumi.Input.mapInputValue<
            AuthorityConfigX509ConfigCaOptions,
            Map<String, dynamic>
          >(caOptions, (value) => value.toMap()),
      'keyUsage':
          pulumi.Input.mapInputValue<
            AuthorityConfigX509ConfigKeyUsage,
            Map<String, dynamic>
          >(keyUsage, (value) => value.toMap()),
      'nameConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityConfigX509ConfigNameConstraints,
            Map<String, dynamic>
          >(nameConstraints, (value) => value.toMap()),
      'policyIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorityConfigX509ConfigPolicyId>,
            List<Map<String, dynamic>>
          >(
            policyIds,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorityConfigX509ConfigPolicyId,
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
          AuthorityConfigX509ConfigAdditionalExtension.fromMap,
        ),
      ),
      aiaOcspServers: pulumi.decodeOptionalInput(
        map['aiaOcspServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      caOptions: pulumi.decodeObjectInput(
        map['caOptions'],
        AuthorityConfigX509ConfigCaOptions.fromMap,
      ),
      keyUsage: pulumi.decodeObjectInput(
        map['keyUsage'],
        AuthorityConfigX509ConfigKeyUsage.fromMap,
      ),
      nameConstraints: pulumi.decodeOptionalObjectInput(
        map['nameConstraints'],
        AuthorityConfigX509ConfigNameConstraints.fromMap,
      ),
      policyIds: pulumi.decodeOptionalInput(
        map['policyIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthorityConfigX509ConfigPolicyId.fromMap,
        ),
      ),
    );
  }
}
