// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scom_monitored_resource_args_doc}
/// The set of arguments for MonitoredResource.
/// {@endtemplate}
/// {@macro pulumi_scom_monitored_resource_args_doc}
class const MonitoredResourceArgs({
  /// Name of the SCOM managed instance.
  required final pulumi.Input<String> instanceName,

  /// The monitored resource name.
  final pulumi.Input<String?>? monitoredResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'monitoredResourceName': ?monitoredResourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      monitoredResourceName: pulumi.decodeOptionalInput(
        map['monitoredResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
