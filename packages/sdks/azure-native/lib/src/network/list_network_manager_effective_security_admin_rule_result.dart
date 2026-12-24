import 'package:pulumi/pulumi.dart' as pulumi;

import 'effective_default_security_admin_rule_response.dart';
import 'effective_security_admin_rule_response.dart';

/// Result data returned by listNetworkManagerEffectiveSecurityAdminRule.
class const ListNetworkManagerEffectiveSecurityAdminRuleResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of NetworkManagerEffectiveSecurityAdminRules
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion>
      >(
        value,
        (items) =>
            pulumi.decodeList<
              ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion
            >(
              items,
              ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'skipToken': ?skipToken, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skipToken: pulumi.decodeOptional(map['skipToken'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion item => item,
    EffectiveSecurityAdminRuleResponse item =>
      ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnionAsEffectiveSecurityAdminRuleResponse(
        item,
      ),
    EffectiveDefaultSecurityAdminRuleResponse item =>
      ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnionAsEffectiveDefaultSecurityAdminRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Custom' =>
      ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnionAsEffectiveSecurityAdminRuleResponse(
        EffectiveSecurityAdminRuleResponse.fromMap(map),
      ),
    'Default' =>
      ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnionAsEffectiveDefaultSecurityAdminRuleResponse(
        EffectiveDefaultSecurityAdminRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion discriminator',
    ),
  };
}

final class const ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnionAsEffectiveSecurityAdminRuleResponse(
  final EffectiveSecurityAdminRuleResponse value,
) extends ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Custom', ...value.toMap()};
}

final class const ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnionAsEffectiveDefaultSecurityAdminRuleResponse(
  final EffectiveDefaultSecurityAdminRuleResponse value,
) extends ListNetworkManagerEffectiveSecurityAdminRuleResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Default', ...value.toMap()};
}
