// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionSyncConfigLambdaConflictHandlerConfig({
  /// ARN for the Lambda function to use as the Conflict Handler.
  final pulumi.Input<String?>? lambdaConflictHandlerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaConflictHandlerArn': ?lambdaConflictHandlerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaConflictHandlerArn: pulumi.decodeOptionalInput(
        map['lambdaConflictHandlerArn'],
        pulumi.decodeString,
      ),
    );
  }
}
