import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_default_security_admin_rulelist_active_security_admin_rules_response.dart';
import 'active_security_admin_rulelist_active_security_admin_rules_response.dart';

/// Result data returned by listActiveSecurityAdminRules.
class const ListActiveSecurityAdminRulesResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of active security admin rules.
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<ListActiveSecurityAdminRulesResultValueUnion>? get valueValue =>
      pulumi.decodeOptional<List<ListActiveSecurityAdminRulesResultValueUnion>>(
        value,
        (items) =>
            pulumi.decodeList<ListActiveSecurityAdminRulesResultValueUnion>(
              items,
              ListActiveSecurityAdminRulesResultValueUnion.fromValue,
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
sealed class ListActiveSecurityAdminRulesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListActiveSecurityAdminRulesResultValueUnion item => item,
    ActiveSecurityAdminRulelistActiveSecurityAdminRulesResponse item =>
      ListActiveSecurityAdminRulesResultValueUnionAsActiveSecurityAdminRulelistActiveSecurityAdminRulesResponse(
        item,
      ),
    ActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse item =>
      ListActiveSecurityAdminRulesResultValueUnionAsActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ListActiveSecurityAdminRulesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListActiveSecurityAdminRulesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Custom' =>
      ListActiveSecurityAdminRulesResultValueUnionAsActiveSecurityAdminRulelistActiveSecurityAdminRulesResponse(
        ActiveSecurityAdminRulelistActiveSecurityAdminRulesResponse.fromMap(
          map,
        ),
      ),
    'Default' =>
      ListActiveSecurityAdminRulesResultValueUnionAsActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse(
        ActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ListActiveSecurityAdminRulesResultValueUnion discriminator',
    ),
  };
}

final class const ListActiveSecurityAdminRulesResultValueUnionAsActiveSecurityAdminRulelistActiveSecurityAdminRulesResponse(
  final ActiveSecurityAdminRulelistActiveSecurityAdminRulesResponse value,
) extends ListActiveSecurityAdminRulesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Custom', ...value.toMap()};
}

final class const ListActiveSecurityAdminRulesResultValueUnionAsActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse(
  final ActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse
  value,
) extends ListActiveSecurityAdminRulesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Default', ...value.toMap()};
}
