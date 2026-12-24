// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_trigger.dart';

/// {@template pulumi_codecommit_trigger_trigger_args_doc}
/// The set of arguments for Trigger.
/// {@endtemplate}
/// {@macro pulumi_codecommit_trigger_trigger_args_doc}
class const TriggerArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name for the repository. This needs to be less than 100 characters.
  required final pulumi.Input<String> repositoryName,

  /// The name of the trigger.
  required final pulumi.Input<List<TriggerTrigger>> triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'repositoryName': repositoryName,
      'triggers':
          pulumi.Input.mapInputValue<
            List<TriggerTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<TriggerTrigger, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(value, TriggerTrigger.fromMap),
      ),
    );
  }
}
