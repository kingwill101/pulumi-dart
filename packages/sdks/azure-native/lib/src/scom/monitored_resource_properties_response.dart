// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a monitored resource.
class const MonitoredResourcePropertiesResponse({
  /// The version of the monitored resource agent version.
  required final pulumi.Input<String> agentVersion,

  /// ComputerName of the monitored resource.
  final pulumi.Input<String?>? computerName,

  /// The connection status of the monitored resource.
  required final pulumi.Input<String> connectionStatus,

  /// The domain name associated with the monitored resource.
  final pulumi.Input<String?>? domainName,

  /// The health status of the monitored resource.
  required final pulumi.Input<String> healthStatus,

  /// Install type of monitored resource.
  required final pulumi.Input<String> installType,

  /// The management server endpoint to which the monitored resource is directed.
  required final pulumi.Input<String> managementServerEndpoint,
  required final pulumi.Input<String> provisioningState,

  /// ArmId of the monitored resource.
  final pulumi.Input<String?>? resourceId,

  /// Location of the monitored resource.
  final pulumi.Input<String?>? resourceLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': agentVersion,
      'computerName': ?computerName,
      'connectionStatus': connectionStatus,
      'domainName': ?domainName,
      'healthStatus': healthStatus,
      'installType': installType,
      'managementServerEndpoint': managementServerEndpoint,
      'provisioningState': provisioningState,
      'resourceId': ?resourceId,
      'resourceLocation': ?resourceLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      connectionStatus: pulumi.decodeInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      installType: pulumi.decodeInput(map['installType'], pulumi.decodeString),
      managementServerEndpoint: pulumi.decodeInput(
        map['managementServerEndpoint'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceLocation: pulumi.decodeOptionalInput(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
