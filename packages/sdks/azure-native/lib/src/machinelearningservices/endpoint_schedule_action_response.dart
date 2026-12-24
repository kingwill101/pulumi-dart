// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointScheduleActionResponse({
  /// Expected value is 'InvokeBatchEndpoint'.
  required final pulumi.Input<String> actionType,

  /// [Required] Defines Schedule action definition details.
  /// &lt;see href="TBD" /&gt;
  required final pulumi.Input<dynamic> endpointInvocationDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'endpointInvocationDefinition': endpointInvocationDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      endpointInvocationDefinition: pulumi.decodeInput(
        map['endpointInvocationDefinition'],
        (value) => value,
      ),
    );
  }
}
