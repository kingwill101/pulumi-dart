// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsDeploymentsResult({
  /// IDs of basic-auth credentials attached to this deployment
  required final pulumi.Input<List<String>> basicAuthCredentialIds,
  required final pulumi.Input<String> createdAt,

  /// Default traffic decision when no policy set matches
  /// Available values: "ALLOW", "BLOCK".
  required final pulumi.Input<String> defaultMode,

  /// Optional free-form description.
  required final pulumi.Input<String> description,

  /// ID of the attached domain ACL. Omitted when none.
  required final pulumi.Input<String> domainAclId,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,

  /// Action applied when an enforcing policy has a runtime Rego error
  /// Available values: "BLOCK", "SKIP".
  required final pulumi.Input<String> onErrorAction,

  /// IDs of policy sets attached to this deployment
  required final pulumi.Input<List<String>> policySetIds,

  /// Whether OPA builtin failures are raised as runtime evaluation errors
  required final pulumi.Input<bool> regoRaiseError,

  /// Tags attached to this deployment
  required final pulumi.Input<Map<String, String>> tags,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuthCredentialIds': basicAuthCredentialIds,
      'createdAt': createdAt,
      'defaultMode': defaultMode,
      'description': description,
      'domainAclId': domainAclId,
      'id': id,
      'name': name,
      'onErrorAction': onErrorAction,
      'policySetIds': policySetIds,
      'regoRaiseError': regoRaiseError,
      'tags': tags,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuthCredentialIds: pulumi.decodeInput(
        map['basicAuthCredentialIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      defaultMode: pulumi.decodeInput(map['defaultMode'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      domainAclId: pulumi.decodeInput(map['domainAclId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onErrorAction: pulumi.decodeInput(
        map['onErrorAction'],
        pulumi.decodeString,
      ),
      policySetIds: pulumi.decodeInput(
        map['policySetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regoRaiseError: pulumi.decodeInput(
        map['regoRaiseError'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
