// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperimentTemplateExperimentReportConfigurationDataSourcesCloudwatchDashboard({
  /// ARN of the CloudWatch dashboard.
  final pulumi.Input<String?>? dashboardArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dashboardArn': ?dashboardArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardArn: pulumi.decodeOptionalInput(
        map['dashboardArn'],
        pulumi.decodeString,
      ),
    );
  }
}
