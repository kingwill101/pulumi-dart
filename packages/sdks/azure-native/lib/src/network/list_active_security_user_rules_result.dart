import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_default_security_user_rulelist_active_security_user_rules_response.dart';
import 'active_security_user_rulelist_active_security_user_rules_response.dart';

/// Result data returned by listActiveSecurityUserRules.
class const ListActiveSecurityUserRulesResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of active security user rules.
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<ListActiveSecurityUserRulesResultValueUnion>? get valueValue =>
      pulumi.decodeOptional<List<ListActiveSecurityUserRulesResultValueUnion>>(
        value,
        (items) =>
            pulumi.decodeList<ListActiveSecurityUserRulesResultValueUnion>(
              items,
              ListActiveSecurityUserRulesResultValueUnion.fromValue,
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
sealed class ListActiveSecurityUserRulesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListActiveSecurityUserRulesResultValueUnion item => item,
    ActiveSecurityUserRulelistActiveSecurityUserRulesResponse item =>
      ListActiveSecurityUserRulesResultValueUnionAsActiveSecurityUserRulelistActiveSecurityUserRulesResponse(
        item,
      ),
    ActiveDefaultSecurityUserRulelistActiveSecurityUserRulesResponse item =>
      ListActiveSecurityUserRulesResultValueUnionAsActiveDefaultSecurityUserRulelistActiveSecurityUserRulesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ListActiveSecurityUserRulesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListActiveSecurityUserRulesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Custom' =>
      ListActiveSecurityUserRulesResultValueUnionAsActiveSecurityUserRulelistActiveSecurityUserRulesResponse(
        ActiveSecurityUserRulelistActiveSecurityUserRulesResponse.fromMap(map),
      ),
    'Default' =>
      ListActiveSecurityUserRulesResultValueUnionAsActiveDefaultSecurityUserRulelistActiveSecurityUserRulesResponse(
        ActiveDefaultSecurityUserRulelistActiveSecurityUserRulesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ListActiveSecurityUserRulesResultValueUnion discriminator',
    ),
  };
}

final class const ListActiveSecurityUserRulesResultValueUnionAsActiveSecurityUserRulelistActiveSecurityUserRulesResponse(
  final ActiveSecurityUserRulelistActiveSecurityUserRulesResponse value,
) extends ListActiveSecurityUserRulesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Custom', ...value.toMap()};
}

final class const ListActiveSecurityUserRulesResultValueUnionAsActiveDefaultSecurityUserRulelistActiveSecurityUserRulesResponse(
  final ActiveDefaultSecurityUserRulelistActiveSecurityUserRulesResponse value,
) extends ListActiveSecurityUserRulesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Default', ...value.toMap()};
}
