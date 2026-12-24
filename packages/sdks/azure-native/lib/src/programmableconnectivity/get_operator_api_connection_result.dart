// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_properties_response.dart';
import 'saas_properties_response.dart';
import 'status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getOperatorApiConnection.
class const GetOperatorApiConnectionResult({
  /// Type of the account the user has with the Operator's Network API infrastructure. AzureManaged | UserManaged.
  final String? accountType,

  /// Application ID of the App Developer that is registered with the Operator in a specific country/region.
  final String? appId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Network API for the current operator in the country/region provided in the linked Operator API Plan.
  final String? camaraApiName,

  /// Details about the Application that would use the Operator's Network APIs.
  final ApplicationPropertiesResponse? configuredApplication,

  /// Reference to the APC Gateway resource ID.
  final String? gatewayId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Reference to the Operator API Plan Resource ID.
  final String? operatorApiPlanId,

  /// Name of the Operator in the linked Operator API Plan belongs to.
  final String? operatorName,

  /// The status of the last operation.
  final String? provisioningState,

  /// Details about the SaaS offer purchased from the marketplace.
  final SaasPropertiesResponse? saasProperties,

  /// The status of the OperatorApiConnection resource.
  final StatusResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountType': ?accountType,
      'appId': ?appId,
      'azureApiVersion': ?azureApiVersion,
      'camaraApiName': ?camaraApiName,
      'configuredApplication': ?configuredApplication?.toMap(),
      'gatewayId': ?gatewayId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'operatorApiPlanId': ?operatorApiPlanId,
      'operatorName': ?operatorName,
      'provisioningState': ?provisioningState,
      'saasProperties': ?saasProperties?.toMap(),
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountType: pulumi.decodeOptional(
        map['accountType'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      camaraApiName: pulumi.decodeOptional(
        map['camaraApiName'],
        pulumi.decodeString,
      ),
      configuredApplication: pulumi.decodeNullableObject(
        map['configuredApplication'],
        ApplicationPropertiesResponse.fromMap,
      ),
      gatewayId: pulumi.decodeOptional(map['gatewayId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operatorApiPlanId: pulumi.decodeOptional(
        map['operatorApiPlanId'],
        pulumi.decodeString,
      ),
      operatorName: pulumi.decodeOptional(
        map['operatorName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      saasProperties: pulumi.decodeNullableObject(
        map['saasProperties'],
        SaasPropertiesResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        StatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
