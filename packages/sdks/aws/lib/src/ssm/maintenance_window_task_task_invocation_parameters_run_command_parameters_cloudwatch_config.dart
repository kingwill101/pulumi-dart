// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersCloudwatchConfig({
  /// The name of the CloudWatch log group where you want to send command output. If you don't specify a group name, Systems Manager automatically creates a log group for you. The log group uses the following naming format: aws/ssm/SystemsManagerDocumentName.
  final pulumi.Input<String?>? cloudwatchLogGroupName,

  /// Enables Systems Manager to send command output to CloudWatch Logs.
  final pulumi.Input<bool?>? cloudwatchOutputEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogGroupName': ?cloudwatchLogGroupName,
      'cloudwatchOutputEnabled': ?cloudwatchOutputEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogGroupName: pulumi.decodeOptionalInput(
        map['cloudwatchLogGroupName'],
        pulumi.decodeString,
      ),
      cloudwatchOutputEnabled: pulumi.decodeOptionalInput(
        map['cloudwatchOutputEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
