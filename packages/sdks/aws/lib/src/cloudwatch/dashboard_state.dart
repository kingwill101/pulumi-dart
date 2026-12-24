// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Dashboard resources.
class const DashboardState({
  /// ARN of the dashboard.
  final pulumi.Input<String?>? dashboardArn,

  /// The detailed information about the dashboard, including what widgets are included and their location on the dashboard. You can read more about the body structure in the [documentation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/CloudWatch-Dashboard-Body-Structure.html).
  final pulumi.Input<String?>? dashboardBody,

  /// The name of the dashboard.
  final pulumi.Input<String?>? dashboardName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardArn': ?dashboardArn,
      'dashboardBody': ?dashboardBody,
      'dashboardName': ?dashboardName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardArn: pulumi.decodeOptionalInput(
        map['dashboardArn'],
        pulumi.decodeString,
      ),
      dashboardBody: pulumi.decodeOptionalInput(
        map['dashboardBody'],
        pulumi.decodeString,
      ),
      dashboardName: pulumi.decodeOptionalInput(
        map['dashboardName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
