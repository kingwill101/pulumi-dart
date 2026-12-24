// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_data_source_windows_performance_counter_data_source_windows_performance_counter_args_doc}
/// The set of arguments for DataSourceWindowsPerformanceCounter.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_data_source_windows_performance_counter_data_source_windows_performance_counter_args_doc}
class const DataSourceWindowsPerformanceCounterArgs({
  /// The friendly name of the performance counter.
  required final pulumi.Input<String> counterName,

  /// The name of the virtual machine instance to which the Windows Performance Counter DataSource be applied. Specify a `*` will apply to all instances.
  required final pulumi.Input<String> instanceName,

  /// The time of sample interval in seconds. Supports values between 10 and 2147483647.
  required final pulumi.Input<int> intervalSeconds,

  /// The Name which should be used for this Log Analytics Windows Performance Counter DataSource. Changing this forces a new Log Analytics Windows Performance Counter DataSource to be created.
  final pulumi.Input<String?>? name,

  /// The object name of the Log Analytics Windows Performance Counter DataSource.
  required final pulumi.Input<String> objectName,

  /// The name of the Resource Group where the Log Analytics Windows Performance Counter DataSource should exist. Changing this forces a new Log Analytics Windows Performance Counter DataSource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Log Analytics Workspace where the Log Analytics Windows Performance Counter DataSource should exist. Changing this forces a new Log Analytics Windows Performance Counter DataSource to be created.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counterName': counterName,
      'instanceName': instanceName,
      'intervalSeconds': intervalSeconds,
      'name': ?name,
      'objectName': objectName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counterName: pulumi.decodeInput(map['counterName'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      intervalSeconds: pulumi.decodeInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectName: pulumi.decodeInput(map['objectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
