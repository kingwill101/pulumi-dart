// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getNetworkBootstrapInterface.
class const GetNetworkBootstrapInterfaceResult({
  /// Additional description of the interface.
  final String? additionalDescription,

  /// Administrative state of the resource.
  final String? administrativeState,

  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration state of the resource.
  final String? configurationState,

  /// Connected to information of the device.
  final String? connectedTo,

  /// Description of the interface.
  final String? description,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Type of the interface.
  final String? interfaceType,

  /// IPv4Address of the interface.
  final String? ipv4Address,

  /// IPv6Address of the interface.
  final String? ipv6Address,

  /// The name of the resource
  final String? name,

  /// Physical identifier of the device.
  final String? physicalIdentifier,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Serial number of the interface. Format of serial Number - Make;Model;HardwareRevisionId;SerialNumber.
  final String? serialNumber,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDescription': ?additionalDescription,
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'connectedTo': ?connectedTo,
      'description': ?description,
      'id': ?id,
      'interfaceType': ?interfaceType,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'name': ?name,
      'physicalIdentifier': ?physicalIdentifier,
      'provisioningState': ?provisioningState,
      'serialNumber': ?serialNumber,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDescription: pulumi.decodeOptional(
        map['additionalDescription'],
        pulumi.decodeString,
      ),
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      connectedTo: pulumi.decodeOptional(
        map['connectedTo'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaceType: pulumi.decodeOptional(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeOptional(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptional(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      physicalIdentifier: pulumi.decodeOptional(
        map['physicalIdentifier'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
