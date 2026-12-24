import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_default_security_user_rule_response.dart';
import 'active_security_user_rule_response.dart';

/// Result data returned by listActiveSecurityUserRule.
class const ListActiveSecurityUserRuleResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of active security user rules.
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<ListActiveSecurityUserRuleResultValueUnion>? get valueValue =>
      pulumi.decodeOptional<List<ListActiveSecurityUserRuleResultValueUnion>>(
        value,
        (items) =>
            pulumi.decodeList<ListActiveSecurityUserRuleResultValueUnion>(
              items,
              ListActiveSecurityUserRuleResultValueUnion.fromValue,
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
sealed class ListActiveSecurityUserRuleResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListActiveSecurityUserRuleResultValueUnion item => item,
    ActiveSecurityUserRuleResponse item =>
      ListActiveSecurityUserRuleResultValueUnionAsActiveSecurityUserRuleResponse(
        item,
      ),
    ActiveDefaultSecurityUserRuleResponse item =>
      ListActiveSecurityUserRuleResultValueUnionAsActiveDefaultSecurityUserRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ListActiveSecurityUserRuleResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListActiveSecurityUserRuleResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Custom' =>
      ListActiveSecurityUserRuleResultValueUnionAsActiveSecurityUserRuleResponse(
        ActiveSecurityUserRuleResponse.fromMap(map),
      ),
    'Default' =>
      ListActiveSecurityUserRuleResultValueUnionAsActiveDefaultSecurityUserRuleResponse(
        ActiveDefaultSecurityUserRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ListActiveSecurityUserRuleResultValueUnion discriminator',
    ),
  };
}

final class const ListActiveSecurityUserRuleResultValueUnionAsActiveSecurityUserRuleResponse(
  final ActiveSecurityUserRuleResponse value,
) extends ListActiveSecurityUserRuleResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Custom', ...value.toMap()};
}

final class const ListActiveSecurityUserRuleResultValueUnionAsActiveDefaultSecurityUserRuleResponse(
  final ActiveDefaultSecurityUserRuleResponse value,
) extends ListActiveSecurityUserRuleResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Default', ...value.toMap()};
}
