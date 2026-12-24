// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrincipalApplicationAssignmentsApplicationAssignment({
  /// ARN of the application.
  required final pulumi.Input<String> applicationArn,

  /// An identifier for an object in IAM Identity Center, such as a user or group.
  required final pulumi.Input<String> principalId,

  /// Entity type for which the assignment will be created. Valid values are `USER` or `GROUP`.
  required final pulumi.Input<String> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'principalId': principalId,
      'principalType': principalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}
