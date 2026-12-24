// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MaintenanceWindowTaskTaskInvocationParametersLambdaParameters({
  /// Pass client-specific information to the Lambda function that you are invoking.
  final pulumi.Input<String?>? clientContext,

  /// JSON to provide to your Lambda function as input.
  final pulumi.Input<String?>? payload,

  /// Specify a Lambda function version or alias name.
  final pulumi.Input<String?>? qualifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientContext': ?clientContext,
      'payload': ?payload,
      'qualifier': ?qualifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientContext: pulumi.decodeOptionalInput(
        map['clientContext'],
        pulumi.decodeString,
      ),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
    );
  }
}
