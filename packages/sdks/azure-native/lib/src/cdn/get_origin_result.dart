// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getOrigin.
class const GetOriginResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Origin is enabled for load balancing or not
  final bool? enabled,

  /// The address of the origin. Domain names, IPv4 addresses, and IPv6 addresses are supported.This should be unique across all origins in an endpoint.
  final String? hostName,

  /// The value of the HTTP port. Must be between 1 and 65535.
  final int? httpPort,

  /// The value of the HTTPS port. Must be between 1 and 65535.
  final int? httpsPort,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The host header value sent to the origin with each request. If you leave this blank, the request hostname determines this value. Azure CDN origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default. This overrides the host header defined at Endpoint
  final String? originHostHeader,

  /// Priority of origin in given origin group for load balancing. Higher priorities will not be used for load balancing if any lower priority origin is healthy.Must be between 1 and 5
  final int? priority,

  /// The approval status for the connection to the Private Link
  final String? privateEndpointStatus,

  /// The Alias of the Private Link resource. Populating this optional field indicates that this origin is 'Private'
  final String? privateLinkAlias,

  /// A custom message to be included in the approval request to connect to the Private Link.
  final String? privateLinkApprovalMessage,

  /// The location of the Private Link resource. Required only if 'privateLinkResourceId' is populated
  final String? privateLinkLocation,

  /// The Resource Id of the Private Link resource. Populating this optional field indicates that this backend is 'Private'
  final String? privateLinkResourceId,

  /// Provisioning status of the origin.
  final String? provisioningState,

  /// Resource status of the origin.
  final String? resourceState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Weight of the origin in given origin group for load balancing. Must be between 1 and 1000
  final int? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'enabled': ?enabled,
      'hostName': ?hostName,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'id': ?id,
      'name': ?name,
      'originHostHeader': ?originHostHeader,
      'priority': ?priority,
      'privateEndpointStatus': ?privateEndpointStatus,
      'privateLinkAlias': ?privateLinkAlias,
      'privateLinkApprovalMessage': ?privateLinkApprovalMessage,
      'privateLinkLocation': ?privateLinkLocation,
      'privateLinkResourceId': ?privateLinkResourceId,
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      httpPort: pulumi.decodeOptional(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptional(map['httpsPort'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      originHostHeader: pulumi.decodeOptional(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      privateEndpointStatus: pulumi.decodeOptional(
        map['privateEndpointStatus'],
        pulumi.decodeString,
      ),
      privateLinkAlias: pulumi.decodeOptional(
        map['privateLinkAlias'],
        pulumi.decodeString,
      ),
      privateLinkApprovalMessage: pulumi.decodeOptional(
        map['privateLinkApprovalMessage'],
        pulumi.decodeString,
      ),
      privateLinkLocation: pulumi.decodeOptional(
        map['privateLinkLocation'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeOptional(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      weight: pulumi.decodeOptional(map['weight'], pulumi.decodeInt),
    );
  }
}
