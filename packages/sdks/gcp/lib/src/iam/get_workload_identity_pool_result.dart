// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workload_identity_pool_attestation_rule.dart';
import 'get_workload_identity_pool_inline_certificate_issuance_config.dart';
import 'get_workload_identity_pool_inline_trust_config.dart';

/// Result data returned by getWorkloadIdentityPool.
class const GetWorkloadIdentityPoolResult({
  final List<GetWorkloadIdentityPoolAttestationRule>? attestationRules,
  final String? deletionPolicy,
  final String? description,
  final bool? disabled,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetWorkloadIdentityPoolInlineCertificateIssuanceConfig>?
  inlineCertificateIssuanceConfigs,
  final List<GetWorkloadIdentityPoolInlineTrustConfig>? inlineTrustConfigs,
  final String? mode,
  final String? name,
  final String? project,
  final String? state,
  final String? workloadIdentityPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationRules': ?switch (attestationRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolAttestationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'id': ?id,
      'inlineCertificateIssuanceConfigs':
          ?switch (inlineCertificateIssuanceConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetWorkloadIdentityPoolInlineCertificateIssuanceConfig,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'inlineTrustConfigs': ?switch (inlineTrustConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolInlineTrustConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mode': ?mode,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'workloadIdentityPoolId': ?workloadIdentityPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationRules: pulumi.decodeOptional(
        map['attestationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolAttestationRule.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inlineCertificateIssuanceConfigs: pulumi.decodeOptional(
        map['inlineCertificateIssuanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolInlineCertificateIssuanceConfig.fromMap,
        ),
      ),
      inlineTrustConfigs: pulumi.decodeOptional(
        map['inlineTrustConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolInlineTrustConfig.fromMap,
        ),
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      workloadIdentityPoolId: pulumi.decodeOptional(
        map['workloadIdentityPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
