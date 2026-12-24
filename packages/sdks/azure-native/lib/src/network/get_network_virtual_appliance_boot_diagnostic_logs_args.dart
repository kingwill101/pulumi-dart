// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_virtual_appliance_boot_diagnostic_logs_args_doc}
/// Arguments for getNetworkVirtualApplianceBootDiagnosticLogs.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_virtual_appliance_boot_diagnostic_logs_args_doc}
class const GetNetworkVirtualApplianceBootDiagnosticLogsArgs({
  /// Specifies the sas-url to the storage blob into which console screen shot for the requested instance will be written
  final pulumi.Input<String?>? consoleScreenshotStorageSasUrl,

  /// The network virtual appliance instance id for which boot diagnostic logs is being requested
  final pulumi.Input<int?>? instanceId,

  /// The name of Network Virtual Appliance.
  required final pulumi.Input<String> networkVirtualApplianceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the sas-url to the storage blob into which serial console logs for the requested instance will be written
  final pulumi.Input<String?>? serialConsoleStorageSasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleScreenshotStorageSasUrl': ?consoleScreenshotStorageSasUrl,
      'instanceId': ?instanceId,
      'networkVirtualApplianceName': networkVirtualApplianceName,
      'resourceGroupName': resourceGroupName,
      'serialConsoleStorageSasUrl': ?serialConsoleStorageSasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleScreenshotStorageSasUrl: pulumi.decodeOptionalInput(
        map['consoleScreenshotStorageSasUrl'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeInt,
      ),
      networkVirtualApplianceName: pulumi.decodeInput(
        map['networkVirtualApplianceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialConsoleStorageSasUrl: pulumi.decodeOptionalInput(
        map['serialConsoleStorageSasUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
