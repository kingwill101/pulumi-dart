// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server endpoint provisioning step status object.
class const ServerEndpointProvisioningStepStatusResponse({
  /// Additional information for the provisioning step
  required final pulumi.Input<Map<String, String>> additionalInformation,

  /// End time of the provisioning step
  required final pulumi.Input<String> endTime,

  /// Error code (HResult) for the provisioning step
  required final pulumi.Input<int> errorCode,

  /// Estimated completion time of the provisioning step in minutes
  required final pulumi.Input<int> minutesLeft,

  /// Name of the provisioning step
  required final pulumi.Input<String> name,

  /// Estimated progress percentage
  required final pulumi.Input<int> progressPercentage,

  /// Start time of the provisioning step
  required final pulumi.Input<String> startTime,

  /// Status of the provisioning step
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInformation': additionalInformation,
      'endTime': endTime,
      'errorCode': errorCode,
      'minutesLeft': minutesLeft,
      'name': name,
      'progressPercentage': progressPercentage,
      'startTime': startTime,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInformation: pulumi.decodeInput(
        map['additionalInformation'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeInt),
      minutesLeft: pulumi.decodeInput(map['minutesLeft'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      progressPercentage: pulumi.decodeInput(
        map['progressPercentage'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
