// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleAnomalyPrioritizedExcludeObservation({
  /// The description of the threshold observation.
  required final pulumi.Input<String> description,

  /// The excluded value per `description`.
  required final pulumi.Input<String> exclude,

  /// The guid of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
  required final pulumi.Input<String> name,

  /// The prioritized value per `description`.
  required final pulumi.Input<String> prioritize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'exclude': exclude,
      'name': name,
      'prioritize': prioritize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      exclude: pulumi.decodeInput(map['exclude'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      prioritize: pulumi.decodeInput(map['prioritize'], pulumi.decodeString),
    );
  }
}
