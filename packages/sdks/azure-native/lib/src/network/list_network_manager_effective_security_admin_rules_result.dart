import 'package:pulumi/pulumi.dart' as pulumi;

import 'effective_default_security_admin_rulelist_network_manager_effective_security_admin_rules_response.dart';
import 'effective_security_admin_rulelist_network_manager_effective_security_admin_rules_response.dart';

/// Result data returned by listNetworkManagerEffectiveSecurityAdminRules.
class const ListNetworkManagerEffectiveSecurityAdminRulesResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of NetworkManagerEffectiveSecurityAdminRules
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion>
      >(
        value,
        (items) =>
            pulumi.decodeList<
              ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion
            >(
              items,
              ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion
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
sealed class ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion item => item,
    EffectiveSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse
    item =>
      ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnionAsEffectiveSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse(
        item,
      ),
    EffectiveDefaultSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse
    item =>
      ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnionAsEffectiveDefaultSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Custom' =>
      ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnionAsEffectiveSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse(
        EffectiveSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse.fromMap(
          map,
        ),
      ),
    'Default' =>
      ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnionAsEffectiveDefaultSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse(
        EffectiveDefaultSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion discriminator',
    ),
  };
}

final class const ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnionAsEffectiveSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse(
  final EffectiveSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse
  value,
) extends ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Custom', ...value.toMap()};
}

final class const ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnionAsEffectiveDefaultSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse(
  final EffectiveDefaultSecurityAdminRulelistNetworkManagerEffectiveSecurityAdminRulesResponse
  value,
) extends ListNetworkManagerEffectiveSecurityAdminRulesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Default', ...value.toMap()};
}
