// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_dynatrace_application_performance_monitoring_spring_cloud_dynatrace_application_performance_monitoring_args_doc}
/// The set of arguments for SpringCloudDynatraceApplicationPerformanceMonitoring.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_dynatrace_application_performance_monitoring_spring_cloud_dynatrace_application_performance_monitoring_args_doc}
class const SpringCloudDynatraceApplicationPerformanceMonitoringArgs({
  /// Specifies the API token of the Dynatrace environment.
  final pulumi.Input<String?>? apiToken,

  /// Specifies the API Url of the Dynatrace environment.
  final pulumi.Input<String?>? apiUrl,

  /// Specifies the endpoint to connect to the Dynatrace environment.
  required final pulumi.Input<String> connectionPoint,

  /// Specifies the Dynatrace environment ID.
  final pulumi.Input<String?>? environmentId,

  /// Specifies whether the Spring Cloud Application Performance Monitoring resource for Application Insights is enabled globally. Defaults to `false`.
  final pulumi.Input<bool?>? globallyEnabled,

  /// The name which should be used for this Spring Cloud Application Performance Monitoring resource for Dynatrace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudServiceId,

  /// Specifies the Dynatrace tenant.
  required final pulumi.Input<String> tenant,

  /// Specifies the internal token that is used for authentication when OneAgent connects to the Dynatrace cluster to send data.
  required final pulumi.Input<String> tenantToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiToken': ?apiToken,
      'apiUrl': ?apiUrl,
      'connectionPoint': connectionPoint,
      'environmentId': ?environmentId,
      'globallyEnabled': ?globallyEnabled,
      'name': ?name,
      'springCloudServiceId': springCloudServiceId,
      'tenant': tenant,
      'tenantToken': tenantToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiToken: pulumi.decodeOptionalInput(
        map['apiToken'],
        pulumi.decodeString,
      ),
      apiUrl: pulumi.decodeOptionalInput(map['apiUrl'], pulumi.decodeString),
      connectionPoint: pulumi.decodeInput(
        map['connectionPoint'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      globallyEnabled: pulumi.decodeOptionalInput(
        map['globallyEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeInput(map['tenant'], pulumi.decodeString),
      tenantToken: pulumi.decodeInput(map['tenantToken'], pulumi.decodeString),
    );
  }
}
