// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authority_config_x509_config_additional_extension.dart';
import 'get_authority_config_x509_config_ca_option.dart';
import 'get_authority_config_x509_config_key_usage.dart';
import 'get_authority_config_x509_config_name_constraint.dart';
import 'get_authority_config_x509_config_policy_id.dart';

class const GetAuthorityConfigX509Config({
  /// Specifies an X.509 extension, which may be used in different parts of X.509 objects like certificates, CSRs, and CRLs.
  required final pulumi.Input<
    List<GetAuthorityConfigX509ConfigAdditionalExtension>
  >
  additionalExtensions,

  /// Describes Online Certificate Status Protocol (OCSP) endpoint addresses that appear in the
  /// "Authority Information Access" extension in the certificate.
  required final pulumi.Input<List<String>> aiaOcspServers,

  /// Describes values that are relevant in a CA certificate.
  required final pulumi.Input<List<GetAuthorityConfigX509ConfigCaOption>>
  caOptions,

  /// Indicates the intended use for keys that correspond to a certificate.
  required final pulumi.Input<List<GetAuthorityConfigX509ConfigKeyUsage>>
  keyUsages,

  /// Describes the X.509 name constraints extension.
  required final pulumi.Input<List<GetAuthorityConfigX509ConfigNameConstraint>>
  nameConstraints,

  /// Describes the X.509 certificate policy object identifiers, per https://tools.ietf.org/html/rfc5280#section-4.2.1.4.
  required final pulumi.Input<List<GetAuthorityConfigX509ConfigPolicyId>>
  policyIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensions':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509ConfigAdditionalExtension>,
            List<Map<String, dynamic>>
          >(
            additionalExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509ConfigAdditionalExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aiaOcspServers': aiaOcspServers,
      'caOptions':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509ConfigCaOption>,
            List<Map<String, dynamic>>
          >(
            caOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509ConfigCaOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyUsages':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509ConfigKeyUsage>,
            List<Map<String, dynamic>>
          >(
            keyUsages,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509ConfigKeyUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nameConstraints':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509ConfigNameConstraint>,
            List<Map<String, dynamic>>
          >(
            nameConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509ConfigNameConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyIds':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509ConfigPolicyId>,
            List<Map<String, dynamic>>
          >(
            policyIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509ConfigPolicyId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExtensions: pulumi.decodeInput(
        map['additionalExtensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509ConfigAdditionalExtension.fromMap,
        ),
      ),
      aiaOcspServers: pulumi.decodeInput(
        map['aiaOcspServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      caOptions: pulumi.decodeInput(
        map['caOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509ConfigCaOption.fromMap,
        ),
      ),
      keyUsages: pulumi.decodeInput(
        map['keyUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509ConfigKeyUsage.fromMap,
        ),
      ),
      nameConstraints: pulumi.decodeInput(
        map['nameConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509ConfigNameConstraint.fromMap,
        ),
      ),
      policyIds: pulumi.decodeInput(
        map['policyIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509ConfigPolicyId.fromMap,
        ),
      ),
    );
  }
}
