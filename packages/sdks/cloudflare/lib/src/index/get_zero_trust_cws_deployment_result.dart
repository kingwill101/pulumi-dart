// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_deployment_filter.dart';

/// Result data returned by getZeroTrustCwsDeployment.
class const GetZeroTrustCwsDeploymentResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,

  /// IDs of basic-auth credentials attached to this deployment
  final List<String>? basicAuthCredentialIds,
  final String? createdAt,

  /// Default traffic decision when no policy set matches
  /// Available values: "ALLOW", "BLOCK".
  final String? defaultMode,

  /// ID of the deployment to retrieve
  final String? deploymentId,

  /// Optional free-form description.
  final String? description,

  /// ID of the attached domain ACL. Omitted when none.
  final String? domainAclId,
  final GetZeroTrustCwsDeploymentFilter? filter,

  /// ID of the deployment to retrieve
  final String? id,

  /// Human-readable name; unique per account
  final String? name,

  /// Action applied when an enforcing policy has a runtime Rego error
  /// Available values: "BLOCK", "SKIP".
  final String? onErrorAction,

  /// IDs of policy sets attached to this deployment
  final List<String>? policySetIds,

  /// Whether OPA builtin failures are raised as runtime evaluation errors
  final bool? regoRaiseError,

  /// Tags attached to this deployment
  final Map<String, String>? tags,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'basicAuthCredentialIds': ?basicAuthCredentialIds,
      'createdAt': ?createdAt,
      'defaultMode': ?defaultMode,
      'deploymentId': ?deploymentId,
      'description': ?description,
      'domainAclId': ?domainAclId,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'name': ?name,
      'onErrorAction': ?onErrorAction,
      'policySetIds': ?policySetIds,
      'regoRaiseError': ?regoRaiseError,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      basicAuthCredentialIds: pulumi.decodeOptional(
        map['basicAuthCredentialIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      defaultMode: pulumi.decodeOptional(
        map['defaultMode'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      domainAclId: pulumi.decodeOptional(
        map['domainAclId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsDeploymentFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      onErrorAction: pulumi.decodeOptional(
        map['onErrorAction'],
        pulumi.decodeString,
      ),
      policySetIds: pulumi.decodeOptional(
        map['policySetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regoRaiseError: pulumi.decodeOptional(
        map['regoRaiseError'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
