// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsDeployment resources.
class const ZeroTrustCwsDeploymentState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,

  /// IDs of basic-auth credentials to attach
  final pulumi.Input<List<String>?>? basicAuthCredentialIds,
  final pulumi.Input<String?>? createdAt,

  /// Default traffic mode: ALLOW or BLOCK
  /// Available values: "ALLOW", "BLOCK".
  final pulumi.Input<String?>? defaultMode,

  /// Optional free-form description.
  final pulumi.Input<String?>? description,

  /// ID of the domain ACL to attach (omit or null for none)
  final pulumi.Input<String?>? domainAclId,

  /// Name of the deployment
  final pulumi.Input<String?>? name,

  /// Action for runtime Rego errors. Omit to use BLOCK.
  /// Available values: "BLOCK", "SKIP".
  final pulumi.Input<String?>? onErrorAction,

  /// IDs of policy sets to attach
  final pulumi.Input<List<String>?>? policySetIds,

  /// Whether OPA builtin failures are raised as runtime evaluation errors. Omit to use the default true value.
  final pulumi.Input<bool?>? regoRaiseError,

  /// Tags to attach. Keys are limited to 256 UTF-8 bytes and values to 1024 UTF-8 bytes.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'basicAuthCredentialIds': ?basicAuthCredentialIds,
      'createdAt': ?createdAt,
      'defaultMode': ?defaultMode,
      'description': ?description,
      'domainAclId': ?domainAclId,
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      basicAuthCredentialIds: pulumi.decodeOptionalInput(
        map['basicAuthCredentialIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      defaultMode: pulumi.decodeOptionalInput(
        map['defaultMode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainAclId: pulumi.decodeOptionalInput(
        map['domainAclId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      onErrorAction: pulumi.decodeOptionalInput(
        map['onErrorAction'],
        pulumi.decodeString,
      ),
      policySetIds: pulumi.decodeOptionalInput(
        map['policySetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regoRaiseError: pulumi.decodeOptionalInput(
        map['regoRaiseError'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
