// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationCloudWatchMonitoringConfiguration({
  /// The name of the log group for log publishing.
  required final pulumi.Input<String> logGroupName,

  /// The specified name prefix for log streams.
  final pulumi.Input<String?>? logStreamNamePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupName': logGroupName,
      'logStreamNamePrefix': ?logStreamNamePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      logStreamNamePrefix: pulumi.decodeOptionalInput(
        map['logStreamNamePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
