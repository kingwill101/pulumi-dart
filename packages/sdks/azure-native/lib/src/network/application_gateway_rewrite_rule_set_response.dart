// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_rewrite_rule_response.dart';

/// Rewrite rule set of an application gateway.
class const ApplicationGatewayRewriteRuleSetResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the rewrite rule set that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the rewrite rule set resource.
  required final pulumi.Input<String> provisioningState,

  /// Rewrite rules in the rewrite rule set.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleResponse>?>?
  rewriteRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'rewriteRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rewriteRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rewriteRules: pulumi.decodeOptionalInput(
        map['rewriteRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleResponse.fromMap,
        ),
      ),
    );
  }
}
