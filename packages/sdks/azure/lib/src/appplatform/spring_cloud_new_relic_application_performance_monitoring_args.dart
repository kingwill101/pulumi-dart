// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_new_relic_application_performance_monitoring_spring_cloud_new_relic_application_performance_monitoring_args_doc}
/// The set of arguments for SpringCloudNewRelicApplicationPerformanceMonitoring.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_new_relic_application_performance_monitoring_spring_cloud_new_relic_application_performance_monitoring_args_doc}
class const SpringCloudNewRelicApplicationPerformanceMonitoringArgs({
  /// Specifies whether enable the agent. Defaults to `true`.
  final pulumi.Input<bool?>? agentEnabled,

  /// Specifies the application name used to report data to New Relic.
  required final pulumi.Input<String> appName,

  /// Specifies the port number to differentiate JVMs for the same app on the same machine.
  final pulumi.Input<int?>? appServerPort,

  /// Specifies whether enable plain text logging of all data sent to New Relic to the agent logfile. Defaults to `false`.
  final pulumi.Input<bool?>? auditModeEnabled,

  /// Specifies whether enable the reporting of data separately for each web app. Defaults to `false`.
  final pulumi.Input<bool?>? autoAppNamingEnabled,

  /// Specifies whether enable the component-based transaction naming. Defaults to `true`.
  final pulumi.Input<bool?>? autoTransactionNamingEnabled,

  /// Specifies whether enable all instrumentation using an `@Trace` annotation. Disabling this causes `@Trace` annotations to be ignored. Defaults to `true`.
  final pulumi.Input<bool?>? customTracingEnabled,

  /// Specifies whether the Spring Cloud Application Performance Monitoring resource for Application Insights is enabled globally. Defaults to `false`.
  final pulumi.Input<bool?>? globallyEnabled,

  /// Specifies a mapping of labels to be added to the New Relic application.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Specifies the license key associated with the New Relic account. This key binds your agent's data to your account in New Relic service.
  required final pulumi.Input<String> licenseKey,

  /// The name which should be used for this Spring Cloud Application Performance Monitoring resource for New Relic. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentEnabled': ?agentEnabled,
      'appName': appName,
      'appServerPort': ?appServerPort,
      'auditModeEnabled': ?auditModeEnabled,
      'autoAppNamingEnabled': ?autoAppNamingEnabled,
      'autoTransactionNamingEnabled': ?autoTransactionNamingEnabled,
      'customTracingEnabled': ?customTracingEnabled,
      'globallyEnabled': ?globallyEnabled,
      'labels': ?labels,
      'licenseKey': licenseKey,
      'name': ?name,
      'springCloudServiceId': springCloudServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentEnabled: pulumi.decodeOptionalInput(
        map['agentEnabled'],
        pulumi.decodeBool,
      ),
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      appServerPort: pulumi.decodeOptionalInput(
        map['appServerPort'],
        pulumi.decodeInt,
      ),
      auditModeEnabled: pulumi.decodeOptionalInput(
        map['auditModeEnabled'],
        pulumi.decodeBool,
      ),
      autoAppNamingEnabled: pulumi.decodeOptionalInput(
        map['autoAppNamingEnabled'],
        pulumi.decodeBool,
      ),
      autoTransactionNamingEnabled: pulumi.decodeOptionalInput(
        map['autoTransactionNamingEnabled'],
        pulumi.decodeBool,
      ),
      customTracingEnabled: pulumi.decodeOptionalInput(
        map['customTracingEnabled'],
        pulumi.decodeBool,
      ),
      globallyEnabled: pulumi.decodeOptionalInput(
        map['globallyEnabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenseKey: pulumi.decodeInput(map['licenseKey'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
