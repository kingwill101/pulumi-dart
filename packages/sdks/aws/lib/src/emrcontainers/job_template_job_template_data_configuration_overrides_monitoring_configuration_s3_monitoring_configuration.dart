import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationS3MonitoringConfiguration({
  /// Amazon S3 destination URI for log publishing.
  required final pulumi.Input<String> logUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logUri': logUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(logUri: pulumi.decodeInput(map['logUri'], pulumi.decodeString));
  }
}
