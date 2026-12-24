// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentActionGroupActionGroupExecutor({
  /// Custom control method for handling the information elicited from the user. Valid values: `RETURN_CONTROL`. To skip using a Lambda function and instead return the predicted action group, in addition to the parameters and information required for it, in the `InvokeAgent` response, specify `RETURN_CONTROL`. Only one of `customControl` or `lambda` can be specified.
  final pulumi.Input<String?>? customControl,

  /// ARN of the Lambda function containing the business logic that is carried out upon invoking the action. Only one of `lambda` or `customControl` can be specified.
  final pulumi.Input<String?>? lambda,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customControl': ?customControl,
      'lambda': ?lambda,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customControl: pulumi.decodeOptionalInput(
        map['customControl'],
        pulumi.decodeString,
      ),
      lambda: pulumi.decodeOptionalInput(map['lambda'], pulumi.decodeString),
    );
  }
}
