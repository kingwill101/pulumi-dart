// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_rule_filter_configuration.dart';

class const GetAccessRuleFilter({
  final pulumi.Input<GetAccessRuleFilterConfiguration?>? configuration,

  /// Defines the direction used to sort returned rules.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Defines the search requirements. When set to `all`, all the search requirements must match. When set to `any`, only one of the search requirements has to match.
  /// Available values: "any", "all".
  required final pulumi.Input<String> match,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  final pulumi.Input<String?>? mode,

  /// Defines the string to search for in the notes of existing IP Access rules.
  /// Notes: For example, the string 'attack' would match IP Access rules with notes 'Attack 26/02' and 'Attack 27/02'. The search is case insensitive.
  final pulumi.Input<String?>? notes,

  /// Defines the field used to sort returned rules.
  /// Available values: "configuration.target", "configuration.value", "mode".
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccessRuleFilterConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'direction': ?direction,
      'match': match,
      'mode': ?mode,
      'notes': ?notes,
      'order': ?order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        GetAccessRuleFilterConfiguration.fromMap,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
