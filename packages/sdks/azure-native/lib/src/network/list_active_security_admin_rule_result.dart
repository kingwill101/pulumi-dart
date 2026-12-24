import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_default_security_admin_rule_response.dart';
import 'active_security_admin_rule_response.dart';

/// Result data returned by listActiveSecurityAdminRule.
class const ListActiveSecurityAdminRuleResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of active security admin rules.
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<ListActiveSecurityAdminRuleResultValueUnion>? get valueValue =>
      pulumi.decodeOptional<List<ListActiveSecurityAdminRuleResultValueUnion>>(
        value,
        (items) =>
            pulumi.decodeList<ListActiveSecurityAdminRuleResultValueUnion>(
              items,
              ListActiveSecurityAdminRuleResultValueUnion.fromValue,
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
sealed class ListActiveSecurityAdminRuleResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListActiveSecurityAdminRuleResultValueUnion item => item,
    ActiveSecurityAdminRuleResponse item =>
      ListActiveSecurityAdminRuleResultValueUnionAsActiveSecurityAdminRuleResponse(
        item,
      ),
    ActiveDefaultSecurityAdminRuleResponse item =>
      ListActiveSecurityAdminRuleResultValueUnionAsActiveDefaultSecurityAdminRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ListActiveSecurityAdminRuleResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListActiveSecurityAdminRuleResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Custom' =>
      ListActiveSecurityAdminRuleResultValueUnionAsActiveSecurityAdminRuleResponse(
        ActiveSecurityAdminRuleResponse.fromMap(map),
      ),
    'Default' =>
      ListActiveSecurityAdminRuleResultValueUnionAsActiveDefaultSecurityAdminRuleResponse(
        ActiveDefaultSecurityAdminRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ListActiveSecurityAdminRuleResultValueUnion discriminator',
    ),
  };
}

final class const ListActiveSecurityAdminRuleResultValueUnionAsActiveSecurityAdminRuleResponse(
  final ActiveSecurityAdminRuleResponse value,
) extends ListActiveSecurityAdminRuleResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Custom', ...value.toMap()};
}

final class const ListActiveSecurityAdminRuleResultValueUnionAsActiveDefaultSecurityAdminRuleResponse(
  final ActiveDefaultSecurityAdminRuleResponse value,
) extends ListActiveSecurityAdminRuleResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Default', ...value.toMap()};
}
