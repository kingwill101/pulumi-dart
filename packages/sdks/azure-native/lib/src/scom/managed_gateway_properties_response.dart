// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a gateway resource.
class const ManagedGatewayPropertiesResponse({
  /// ComputerName of the gateway to be monitored.
  final pulumi.Input<String?>? computerName,

  /// The connection status of the gateway resource.
  required final pulumi.Input<String> connectionStatus,

  /// The domain name associated with the gateway to be monitored.
  final pulumi.Input<String?>? domainName,

  /// The health status of the gateway resource.
  required final pulumi.Input<String> healthStatus,

  /// Install type of gateway resource.
  required final pulumi.Input<String> installType,

  /// The management server endpoint to which the gateway is directed.
  required final pulumi.Input<String> managementServerEndpoint,
  required final pulumi.Input<String> provisioningState,

  /// ArmId of the gateway to be monitored.
  final pulumi.Input<String?>? resourceId,

  /// Location of the gateway to be monitored.
  final pulumi.Input<String?>? resourceLocation,

  /// The version of the gateway resource.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': ?computerName,
      'connectionStatus': connectionStatus,
      'domainName': ?domainName,
      'healthStatus': healthStatus,
      'installType': installType,
      'managementServerEndpoint': managementServerEndpoint,
      'provisioningState': provisioningState,
      'resourceId': ?resourceId,
      'resourceLocation': ?resourceLocation,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
