// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DataSourceWindowsPerformanceCounter resources.
class const DataSourceWindowsPerformanceCounterState({
  /// The friendly name of the performance counter.
  final pulumi.Input<String?>? counterName,

  /// The name of the virtual machine instance to which the Windows Performance Counter DataSource be applied. Specify a `*` will apply to all instances.
  final pulumi.Input<String?>? instanceName,

  /// The time of sample interval in seconds. Supports values between 10 and 2147483647.
  final pulumi.Input<int?>? intervalSeconds,

  /// The Name which should be used for this Log Analytics Windows Performance Counter DataSource. Changing this forces a new Log Analytics Windows Performance Counter DataSource to be created.
  final pulumi.Input<String?>? name,

  /// The object name of the Log Analytics Windows Performance Counter DataSource.
  final pulumi.Input<String?>? objectName,

  /// The name of the Resource Group where the Log Analytics Windows Performance Counter DataSource should exist. Changing this forces a new Log Analytics Windows Performance Counter DataSource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The name of the Log Analytics Workspace where the Log Analytics Windows Performance Counter DataSource should exist. Changing this forces a new Log Analytics Windows Performance Counter DataSource to be created.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counterName': ?counterName,
      'instanceName': ?instanceName,
      'intervalSeconds': ?intervalSeconds,
      'name': ?name,
      'objectName': ?objectName,
      'resourceGroupName': ?resourceGroupName,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counterName: pulumi.decodeOptionalInput(
        map['counterName'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      intervalSeconds: pulumi.decodeOptionalInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectName: pulumi.decodeOptionalInput(
        map['objectName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
