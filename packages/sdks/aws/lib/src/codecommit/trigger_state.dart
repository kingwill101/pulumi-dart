// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_trigger.dart';

/// Input properties used for looking up and filtering Trigger resources.
class const TriggerState({
  /// System-generated unique identifier.
  final pulumi.Input<String?>? configurationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name for the repository. This needs to be less than 100 characters.
  final pulumi.Input<String?>? repositoryName,

  /// The name of the trigger.
  final pulumi.Input<List<TriggerTrigger>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationId': ?configurationId,
      'region': ?region,
      'repositoryName': ?repositoryName,
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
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
      configurationId: pulumi.decodeOptionalInput(
        map['configurationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(value, TriggerTrigger.fromMap),
      ),
    );
  }
}
