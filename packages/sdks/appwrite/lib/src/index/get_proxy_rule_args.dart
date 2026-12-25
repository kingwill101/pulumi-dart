import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_proxy_rule_get_proxy_rule_args_doc}
/// Arguments for getProxyRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_proxy_rule_get_proxy_rule_args_doc}
class const GetProxyRuleArgs({
  final pulumi.Input<String?>? domain,
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'id': ?id,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
