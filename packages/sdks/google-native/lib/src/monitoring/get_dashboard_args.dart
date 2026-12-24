// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_v1_get_dashboard_args_doc}
/// Arguments for getDashboard.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v1_get_dashboard_args_doc}
class const GetDashboardArgs({
  required final pulumi.Input<String> dashboardId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dashboardId': dashboardId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardId: pulumi.decodeInput(map['dashboardId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
