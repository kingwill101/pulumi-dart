// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_elastic_application_performance_monitoring_spring_cloud_elastic_application_performance_monitoring_args_doc}
/// The set of arguments for SpringCloudElasticApplicationPerformanceMonitoring.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_elastic_application_performance_monitoring_spring_cloud_elastic_application_performance_monitoring_args_doc}
class const SpringCloudElasticApplicationPerformanceMonitoringArgs({
  /// Specifies a list of the packages which should be used to determine whether a stack trace frame is an in-app frame or a library frame. This is a comma separated list of package names.
  required final pulumi.Input<List<String>> applicationPackages,

  /// Specifies whether the Spring Cloud Application Performance Monitoring resource for Application Insights is enabled globally. Defaults to `false`.
  final pulumi.Input<bool?>? globallyEnabled,

  /// The name which should be used for this Spring Cloud Application Performance Monitoring resource for Elastic. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the server URL. The URL must be fully qualified, including protocol (http or https) and port.
  required final pulumi.Input<String> serverUrl,

  /// Specifies the service name which is used to keep all the errors and transactions of your service together and is the primary filter in the Elastic APM user interface.
  required final pulumi.Input<String> serviceName,

  /// The ID of the Spring Cloud Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationPackages': applicationPackages,
      'globallyEnabled': ?globallyEnabled,
      'name': ?name,
      'serverUrl': serverUrl,
      'serviceName': serviceName,
      'springCloudServiceId': springCloudServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationPackages: pulumi.decodeInput(
        map['applicationPackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      globallyEnabled: pulumi.decodeOptionalInput(
        map['globallyEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverUrl: pulumi.decodeInput(map['serverUrl'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
