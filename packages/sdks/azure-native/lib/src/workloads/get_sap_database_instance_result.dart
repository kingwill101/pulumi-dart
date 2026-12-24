// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_vm_details_response.dart';
import 'load_balancer_details_response.dart';
import 'sapvirtual_instance_error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSapDatabaseInstance.
class const GetSapDatabaseInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Database SID name.
  final String? databaseSid,

  /// Database type, that is if the DB is HANA, DB2, Oracle, SAP ASE, Max DB or MS SQL Server.
  final String? databaseType,

  /// Defines the errors related to Database resource.
  final SAPVirtualInstanceErrorResponse? errors,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Database IP Address.
  final String? ipAddress,

  /// The Load Balancer details such as LoadBalancer ID attached to Database Virtual Machines
  final LoadBalancerDetailsResponse? loadBalancerDetails,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Defines the SAP Instance status.
  final String? status,

  /// Database subnet.
  final String? subnet,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The list of virtual machines corresponding to the Database resource.
  final List<DatabaseVmDetailsResponse>? vmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'databaseSid': ?databaseSid,
      'databaseType': ?databaseType,
      'errors': ?errors?.toMap(),
      'id': ?id,
      'ipAddress': ?ipAddress,
      'loadBalancerDetails': ?loadBalancerDetails?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'subnet': ?subnet,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmDetails': ?switch (vmDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DatabaseVmDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      databaseSid: pulumi.decodeOptional(
        map['databaseSid'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptional(
        map['databaseType'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        SAPVirtualInstanceErrorResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      loadBalancerDetails: pulumi.decodeNullableObject(
        map['loadBalancerDetails'],
        LoadBalancerDetailsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subnet: pulumi.decodeOptional(map['subnet'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmDetails: pulumi.decodeOptional(
        map['vmDetails'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseVmDetailsResponse.fromMap),
      ),
    );
  }
}
