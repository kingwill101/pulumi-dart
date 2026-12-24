// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobScheduleActionResponse({
  /// Expected value is 'CreateJob'.
  required final pulumi.Input<String> actionType,

  /// [Required] Defines Schedule action definition details.
  required final pulumi.Input<dynamic> jobDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'jobDefinition': jobDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      jobDefinition: pulumi.decodeInput(map['jobDefinition'], (value) => value),
    );
  }
}
