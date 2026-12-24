// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_deployment_zero_trust_cws_deployment_args_doc}
/// The set of arguments for ZeroTrustCwsDeployment.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_deployment_zero_trust_cws_deployment_args_doc}
class const ZeroTrustCwsDeploymentArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// IDs of basic-auth credentials to attach
  required final pulumi.Input<List<String>> basicAuthCredentialIds,

  /// Default traffic mode: ALLOW or BLOCK
  /// Available values: "ALLOW", "BLOCK".
  required final pulumi.Input<String> defaultMode,

  /// Optional free-form description.
  final pulumi.Input<String?>? description,

  /// ID of the domain ACL to attach (omit or null for none)
  final pulumi.Input<String?>? domainAclId,

  /// Name of the deployment
  required final pulumi.Input<String> name,

  /// Action for runtime Rego errors. Omit to use BLOCK.
  /// Available values: "BLOCK", "SKIP".
  final pulumi.Input<String?>? onErrorAction,

  /// IDs of policy sets to attach
  required final pulumi.Input<List<String>> policySetIds,

  /// Whether OPA builtin failures are raised as runtime evaluation errors. Omit to use the default true value.
  final pulumi.Input<bool?>? regoRaiseError,

  /// Tags to attach. Keys are limited to 256 UTF-8 bytes and values to 1024 UTF-8 bytes.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'basicAuthCredentialIds': basicAuthCredentialIds,
      'defaultMode': defaultMode,
      'description': ?description,
      'domainAclId': ?domainAclId,
      'name': name,
      'onErrorAction': ?onErrorAction,
      'policySetIds': policySetIds,
      'regoRaiseError': ?regoRaiseError,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      basicAuthCredentialIds: pulumi.decodeInput(
        map['basicAuthCredentialIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultMode: pulumi.decodeInput(map['defaultMode'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainAclId: pulumi.decodeOptionalInput(
        map['domainAclId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onErrorAction: pulumi.decodeOptionalInput(
        map['onErrorAction'],
        pulumi.decodeString,
      ),
      policySetIds: pulumi.decodeInput(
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
    );
  }
}
