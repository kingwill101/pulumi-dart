import 'package:pulumi/pulumi.dart' as pulumi;

import 'escalation_step.dart';

/// {@template pulumi_index_escalation_escalation_args_doc}
/// The set of arguments for Escalation.
/// {@endtemplate}
/// {@macro pulumi_index_escalation_escalation_args_doc}
class const EscalationArgs({
  /// The escalation ID. Generated when not set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? escalationId,

  /// The escalation name, up to 128 characters.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// How many more times the steps run from the first while nobody acknowledges the alert, from 0 to 9. Each round starts a monitor's cooldown after the last step. Defaults to 0.
  final pulumi.Input<int?>? repeat,

  /// The steps notified in order while nobody acknowledges the alert, up to 100. Each needs at least one of roles or user_ids.
  required final pulumi.Input<List<EscalationStep>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'escalationId': ?escalationId,
      'name': ?name,
      'organizationId': ?organizationId,
      'repeat': ?repeat,
      'steps':
          pulumi.Input.mapInputValue<
            List<EscalationStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<EscalationStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      escalationId: pulumi.decodeOptionalInput(
        map['escalationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      repeat: pulumi.decodeOptionalInput(map['repeat'], pulumi.decodeInt),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, EscalationStep.fromMap),
      ),
    );
  }
}
