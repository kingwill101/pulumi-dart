// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamOpensearchserverlessConfigurationS3ConfigurationCloudwatchLoggingOptions({
  /// Enables or disables the logging. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// CloudWatch group name for logging. This value is required if `enabled` is true.
  final pulumi.Input<String?>? logGroupName,

  /// CloudWatch log stream name for logging. This value is required if `enabled` is true.
  final pulumi.Input<String?>? logStreamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'logGroupName': ?logGroupName,
      'logStreamName': ?logStreamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logGroupName: pulumi.decodeOptionalInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      logStreamName: pulumi.decodeOptionalInput(
        map['logStreamName'],
        pulumi.decodeString,
      ),
    );
  }
}
