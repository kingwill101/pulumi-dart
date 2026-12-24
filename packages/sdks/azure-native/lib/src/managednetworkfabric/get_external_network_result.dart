// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_route_policy_response.dart';
import 'external_network_properties_response_option_aproperties.dart';
import 'import_route_policy_response.dart';
import 'l3_option_bproperties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getExternalNetwork.
class const GetExternalNetworkResult({
  /// Administrative state of the resource.
  final String? administrativeState,

  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration state of the resource.
  final String? configurationState,

  /// Export Route Policy either IPv4 or IPv6.
  final ExportRoutePolicyResponse? exportRoutePolicy,

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final String? exportRoutePolicyId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Import Route Policy either IPv4 or IPv6.
  final ImportRoutePolicyResponse? importRoutePolicy,

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final String? importRoutePolicyId,

  /// The name of the resource
  final String? name,

  /// ARM Resource ID of the networkToNetworkInterconnectId of the ExternalNetwork resource.
  final String? networkToNetworkInterconnectId,

  /// option A properties object
  final ExternalNetworkPropertiesResponseOptionAProperties? optionAProperties,

  /// option B properties object
  final L3OptionBPropertiesResponse? optionBProperties,

  /// Peering option list.
  final String? peeringOption,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'exportRoutePolicy': ?exportRoutePolicy?.toMap(),
      'exportRoutePolicyId': ?exportRoutePolicyId,
      'id': ?id,
      'importRoutePolicy': ?importRoutePolicy?.toMap(),
      'importRoutePolicyId': ?importRoutePolicyId,
      'name': ?name,
      'networkToNetworkInterconnectId': ?networkToNetworkInterconnectId,
      'optionAProperties': ?optionAProperties?.toMap(),
      'optionBProperties': ?optionBProperties?.toMap(),
      'peeringOption': ?peeringOption,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      exportRoutePolicy: pulumi.decodeNullableObject(
        map['exportRoutePolicy'],
        ExportRoutePolicyResponse.fromMap,
      ),
      exportRoutePolicyId: pulumi.decodeOptional(
        map['exportRoutePolicyId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importRoutePolicy: pulumi.decodeNullableObject(
        map['importRoutePolicy'],
        ImportRoutePolicyResponse.fromMap,
      ),
      importRoutePolicyId: pulumi.decodeOptional(
        map['importRoutePolicyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkToNetworkInterconnectId: pulumi.decodeOptional(
        map['networkToNetworkInterconnectId'],
        pulumi.decodeString,
      ),
      optionAProperties: pulumi.decodeNullableObject(
        map['optionAProperties'],
        ExternalNetworkPropertiesResponseOptionAProperties.fromMap,
      ),
      optionBProperties: pulumi.decodeNullableObject(
        map['optionBProperties'],
        L3OptionBPropertiesResponse.fromMap,
      ),
      peeringOption: pulumi.decodeOptional(
        map['peeringOption'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
