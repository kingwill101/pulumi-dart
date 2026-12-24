// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleAnomalyDuplicatePrioritizedExcludeObservation({
  /// The description of the prioritized exclude observation.
  final pulumi.Input<String?>? description,

  /// The excluded value per `description`.
  final pulumi.Input<String?>? exclude,

  /// The name of the prioritized exclude observation.
  required final pulumi.Input<String> name,

  /// The prioritized value per `description`.
  final pulumi.Input<String?>? prioritize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'exclude': ?exclude,
      'name': name,
      'prioritize': ?prioritize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      exclude: pulumi.decodeOptionalInput(map['exclude'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      prioritize: pulumi.decodeOptionalInput(
        map['prioritize'],
        pulumi.decodeString,
      ),
    );
  }
}
