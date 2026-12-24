// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workload_identity_pool_provider_aw.dart';
import 'get_workload_identity_pool_provider_oidc.dart';
import 'get_workload_identity_pool_provider_saml.dart';
import 'get_workload_identity_pool_provider_x509.dart';

/// Result data returned by getWorkloadIdentityPoolProvider.
class const GetWorkloadIdentityPoolProviderResult({
  final List<String>? actorProviders,
  final String? attributeCondition,
  final Map<String, String>? attributeMapping,
  final List<GetWorkloadIdentityPoolProviderAw>? aws,
  final String? deletionPolicy,
  final String? description,
  final bool? disabled,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final List<GetWorkloadIdentityPoolProviderOidc>? oidcs,
  final String? project,
  final List<GetWorkloadIdentityPoolProviderSaml>? samls,
  final String? state,
  final String? workloadIdentityPoolId,
  final String? workloadIdentityPoolProviderId,
  final List<GetWorkloadIdentityPoolProviderX509>? x509s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorProviders': ?actorProviders,
      'attributeCondition': ?attributeCondition,
      'attributeMapping': ?attributeMapping,
      'aws': ?switch (aws) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolProviderAw,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'oidcs': ?switch (oidcs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolProviderOidc,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'samls': ?switch (samls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolProviderSaml,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'workloadIdentityPoolId': ?workloadIdentityPoolId,
      'workloadIdentityPoolProviderId': ?workloadIdentityPoolProviderId,
      'x509s': ?switch (x509s) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolProviderX509,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorProviders: pulumi.decodeOptional(
        map['actorProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributeCondition: pulumi.decodeOptional(
        map['attributeCondition'],
        pulumi.decodeString,
      ),
      attributeMapping: pulumi.decodeOptional(
        map['attributeMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      aws: pulumi.decodeOptional(
        map['aws'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolProviderAw.fromMap,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oidcs: pulumi.decodeOptional(
        map['oidcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolProviderOidc.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      samls: pulumi.decodeOptional(
        map['samls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolProviderSaml.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      workloadIdentityPoolId: pulumi.decodeOptional(
        map['workloadIdentityPoolId'],
        pulumi.decodeString,
      ),
      workloadIdentityPoolProviderId: pulumi.decodeOptional(
        map['workloadIdentityPoolProviderId'],
        pulumi.decodeString,
      ),
      x509s: pulumi.decodeOptional(
        map['x509s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolProviderX509.fromMap,
        ),
      ),
    );
  }
}
