// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Virtual Network route contract used to pass routing information for a Virtual Network.
class const VnetRouteResponse({
  /// The ending address for this route. If the start address is specified in CIDR notation, this must be omitted.
  final pulumi.Input<String?>? endAddress,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The type of route this is:
  /// DEFAULT - By default, every app has routes to the local address ranges specified by RFC1918
  /// INHERITED - Routes inherited from the real Virtual Network routes
  /// STATIC - Static route set on the app only
  ///
  /// These values will be used for syncing an app's routes with those from a Virtual Network.
  final pulumi.Input<String?>? routeType,

  /// The starting address for this route. This may also include a CIDR notation, in which case the end address must not be specified.
  final pulumi.Input<String?>? startAddress,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endAddress': ?endAddress,
      'id': id,
      'kind': ?kind,
      'name': name,
      'routeType': ?routeType,
      'startAddress': ?startAddress,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endAddress: pulumi.decodeOptionalInput(
        map['endAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routeType: pulumi.decodeOptionalInput(
        map['routeType'],
        pulumi.decodeString,
      ),
      startAddress: pulumi.decodeOptionalInput(
        map['startAddress'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
