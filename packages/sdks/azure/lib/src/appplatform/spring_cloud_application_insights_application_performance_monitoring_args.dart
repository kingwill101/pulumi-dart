// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_application_insights_application_performance_monitoring_spring_cloud_application_insights_application_performance_monitoring_args_doc}
/// The set of arguments for SpringCloudApplicationInsightsApplicationPerformanceMonitoring.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_application_insights_application_performance_monitoring_spring_cloud_application_insights_application_performance_monitoring_args_doc}
class const SpringCloudApplicationInsightsApplicationPerformanceMonitoringArgs({
  /// The instrumentation key used to push data to Application Insights.
  final pulumi.Input<String?>? connectionString,

  /// Specifies whether the Spring Cloud Application Performance Monitoring resource for Application Insights is enabled globally. Defaults to `false`.
  final pulumi.Input<bool?>? globallyEnabled,

  /// The name which should be used for this Spring Cloud Application Performance Monitoring resource for Application Insights. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the cloud role instance.
  final pulumi.Input<String?>? roleInstance,

  /// Specifies the cloud role name used to label the component on the application map.
  final pulumi.Input<String?>? roleName,

  /// Specifies the percentage for fixed-percentage sampling.
  final pulumi.Input<int?>? samplingPercentage,

  /// Specifies the number of requests per second for the rate-limited sampling.
  final pulumi.Input<int?>? samplingRequestsPerSecond,

  /// The ID of the Spring Cloud Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'globallyEnabled': ?globallyEnabled,
      'name': ?name,
      'roleInstance': ?roleInstance,
      'roleName': ?roleName,
      'samplingPercentage': ?samplingPercentage,
      'samplingRequestsPerSecond': ?samplingRequestsPerSecond,
      'springCloudServiceId': springCloudServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      globallyEnabled: pulumi.decodeOptionalInput(
        map['globallyEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      roleInstance: pulumi.decodeOptionalInput(
        map['roleInstance'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      samplingPercentage: pulumi.decodeOptionalInput(
        map['samplingPercentage'],
        pulumi.decodeInt,
      ),
      samplingRequestsPerSecond: pulumi.decodeOptionalInput(
        map['samplingRequestsPerSecond'],
        pulumi.decodeInt,
      ),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
