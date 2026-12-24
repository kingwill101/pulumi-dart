// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_http_rule_from_not_source_ip_block.dart';
import 'authz_policy_http_rule_from_not_source_principal.dart';
import 'authz_policy_http_rule_from_not_source_resource.dart';

class const AuthzPolicyHttpRuleFromNotSource({
  /// A list of IP addresses or IP address ranges to match against the source IP address of the request. Limited to 10 ipBlocks per Authorization Policy
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleFromNotSourceIpBlock>?>? ipBlocks,

  /// A list of identities derived from the client's certificate. This field will not match on a request unless mutual TLS is enabled for the Forwarding rule or Gateway. Each identity is a string whose value is matched against the URI SAN, or DNS SAN or the subject field in the client's certificate. The match can be exact, prefix, suffix or a substring match. One of exact, prefix, suffix or contains must be specified.
  /// Limited to 5 principals.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleFromNotSourcePrincipal>?>?
  principals,

  /// A list of resources to match against the resource of the source VM of a request.
  /// Limited to 5 resources.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleFromNotSourceResource>?>?
  resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipBlocks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleFromNotSourceIpBlock>,
            List<Map<String, dynamic>>
          >(
            ipBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleFromNotSourceIpBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleFromNotSourcePrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleFromNotSourcePrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleFromNotSourceResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleFromNotSourceResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipBlocks: pulumi.decodeOptionalInput(
        map['ipBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleFromNotSourceIpBlock.fromMap,
        ),
      ),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleFromNotSourcePrincipal.fromMap,
        ),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleFromNotSourceResource.fromMap,
        ),
      ),
    );
  }
}
