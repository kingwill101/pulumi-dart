import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_group.dart';
import 'diagnostics.dart';
import 'suppression.dart';

/// {@template pulumi_alertsmanagement_action_rule_by_name_args_doc}
/// The set of arguments for ActionRuleByName.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_action_rule_by_name_args_doc}
class const ActionRuleByNameArgs({
  /// The name of action rule that needs to be created/updated
  final pulumi.Input<String?>? actionRuleName,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// action rule properties
  final pulumi.Input<dynamic>? properties,

  /// Resource group name where the resource is created.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<ActionRuleByNameArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ActionRuleByNameArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : ActionRuleByNameArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRuleName': ?actionRuleName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRuleName: pulumi.decodeOptionalInput(
        map['actionRuleName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ActionRuleByNameArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ActionRuleByNameArgsPropertiesUnion item => item,
    ActionGroup item => ActionRuleByNameArgsPropertiesUnionAsActionGroup(item),
    Diagnostics item => ActionRuleByNameArgsPropertiesUnionAsDiagnostics(item),
    Suppression item => ActionRuleByNameArgsPropertiesUnionAsSuppression(item),
    Map map => pulumi.decodeObject(
      map,
      ActionRuleByNameArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ActionRuleByNameArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ActionGroup' => ActionRuleByNameArgsPropertiesUnionAsActionGroup(
      ActionGroup.fromMap(map),
    ),
    'Diagnostics' => ActionRuleByNameArgsPropertiesUnionAsDiagnostics(
      Diagnostics.fromMap(map),
    ),
    'Suppression' => ActionRuleByNameArgsPropertiesUnionAsSuppression(
      Suppression.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ActionRuleByNameArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ActionRuleByNameArgsPropertiesUnionAsActionGroup(
  final ActionGroup value,
) extends ActionRuleByNameArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ActionGroup', ...value.toMap()};
}

final class const ActionRuleByNameArgsPropertiesUnionAsDiagnostics(
  final Diagnostics value,
) extends ActionRuleByNameArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Diagnostics', ...value.toMap()};
}

final class const ActionRuleByNameArgsPropertiesUnionAsSuppression(
  final Suppression value,
) extends ActionRuleByNameArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Suppression', ...value.toMap()};
}
