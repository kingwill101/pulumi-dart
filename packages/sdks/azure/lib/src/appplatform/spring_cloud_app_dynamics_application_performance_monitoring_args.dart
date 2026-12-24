// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_app_dynamics_application_performance_monitoring_spring_cloud_app_dynamics_application_performance_monitoring_args_doc}
/// The set of arguments for SpringCloudAppDynamicsApplicationPerformanceMonitoring.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_app_dynamics_application_performance_monitoring_spring_cloud_app_dynamics_application_performance_monitoring_args_doc}
class const SpringCloudAppDynamicsApplicationPerformanceMonitoringArgs({
  /// Specifies the account access key used to authenticate with the Controller.
  required final pulumi.Input<String> agentAccountAccessKey,

  /// Specifies the account name of the App Dynamics account.
  required final pulumi.Input<String> agentAccountName,

  /// Specifies the name of the logical business application that this JVM node belongs to.
  final pulumi.Input<String?>? agentApplicationName,

  /// Specifies the name of the node. Where JVMs are dynamically created.
  final pulumi.Input<String?>? agentNodeName,

  /// Specifies the name of the tier that this JVM node belongs to.
  final pulumi.Input<String?>? agentTierName,

  /// Specifies the unique host ID which is used to Logically partition a single physical host or virtual machine such that it appears to the Controller that the application is running on different machines.
  final pulumi.Input<String?>? agentUniqueHostId,

  /// Specifies the hostname or the IP address of the AppDynamics Controller.
  required final pulumi.Input<String> controllerHostName,

  /// Specifies the HTTP(S) port of the AppDynamics Controller. This is the port used to access the AppDynamics browser-based user interface.
  final pulumi.Input<int?>? controllerPort,

  /// Specifies whether enable use SSL (HTTPS) to connect to the AppDynamics Controller.
  final pulumi.Input<bool?>? controllerSslEnabled,

  /// Specifies whether the Spring Cloud Application Performance Monitoring resource for Application Insights is enabled globally. Defaults to `false`.
  final pulumi.Input<bool?>? globallyEnabled,

  /// The name which should be used for this Spring Cloud Application Performance Monitoring resource for App Dynamics. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAccountAccessKey': agentAccountAccessKey,
      'agentAccountName': agentAccountName,
      'agentApplicationName': ?agentApplicationName,
      'agentNodeName': ?agentNodeName,
      'agentTierName': ?agentTierName,
      'agentUniqueHostId': ?agentUniqueHostId,
      'controllerHostName': controllerHostName,
      'controllerPort': ?controllerPort,
      'controllerSslEnabled': ?controllerSslEnabled,
      'globallyEnabled': ?globallyEnabled,
      'name': ?name,
      'springCloudServiceId': springCloudServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAccountAccessKey: pulumi.decodeInput(
        map['agentAccountAccessKey'],
        pulumi.decodeString,
      ),
      agentAccountName: pulumi.decodeInput(
        map['agentAccountName'],
        pulumi.decodeString,
      ),
      agentApplicationName: pulumi.decodeOptionalInput(
        map['agentApplicationName'],
        pulumi.decodeString,
      ),
      agentNodeName: pulumi.decodeOptionalInput(
        map['agentNodeName'],
        pulumi.decodeString,
      ),
      agentTierName: pulumi.decodeOptionalInput(
        map['agentTierName'],
        pulumi.decodeString,
      ),
      agentUniqueHostId: pulumi.decodeOptionalInput(
        map['agentUniqueHostId'],
        pulumi.decodeString,
      ),
      controllerHostName: pulumi.decodeInput(
        map['controllerHostName'],
        pulumi.decodeString,
      ),
      controllerPort: pulumi.decodeOptionalInput(
        map['controllerPort'],
        pulumi.decodeInt,
      ),
      controllerSslEnabled: pulumi.decodeOptionalInput(
        map['controllerSslEnabled'],
        pulumi.decodeBool,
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
    );
  }
}
