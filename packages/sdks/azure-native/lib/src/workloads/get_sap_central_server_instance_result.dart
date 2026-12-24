// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'central_server_vm_details_response.dart';
import 'enqueue_replication_server_properties_response.dart';
import 'enqueue_server_properties_response.dart';
import 'gateway_server_properties_response.dart';
import 'load_balancer_details_response.dart';
import 'message_server_properties_response.dart';
import 'sapvirtual_instance_error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSapCentralServerInstance.
class const GetSapCentralServerInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Defines the SAP Enqueue Replication Server (ERS) properties.
  final EnqueueReplicationServerPropertiesResponse?
  enqueueReplicationServerProperties,

  /// Defines the SAP Enqueue Server properties.
  final EnqueueServerPropertiesResponse? enqueueServerProperties,

  /// Defines the errors related to SAP Central Services Instance resource.
  final SAPVirtualInstanceErrorResponse? errors,

  /// Defines the SAP Gateway Server properties.
  final GatewayServerPropertiesResponse? gatewayServerProperties,

  /// Defines the health of SAP Instances.
  final String? health,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The central services instance number.
  final String? instanceNo,

  /// The central services instance Kernel Patch level.
  final String? kernelPatch,

  /// The central services instance Kernel Version.
  final String? kernelVersion,

  /// The Load Balancer details such as LoadBalancer ID attached to ASCS Virtual Machines
  final LoadBalancerDetailsResponse? loadBalancerDetails,

  /// The geo-location where the resource lives
  final String? location,

  /// Defines the SAP message server properties.
  final MessageServerPropertiesResponse? messageServerProperties,

  /// The name of the resource
  final String? name,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Defines the SAP Instance status.
  final String? status,

  /// The central services instance subnet.
  final String? subnet,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The list of virtual machines corresponding to the Central Services instance.
  final List<CentralServerVmDetailsResponse>? vmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'enqueueReplicationServerProperties': ?enqueueReplicationServerProperties
          ?.toMap(),
      'enqueueServerProperties': ?enqueueServerProperties?.toMap(),
      'errors': ?errors?.toMap(),
      'gatewayServerProperties': ?gatewayServerProperties?.toMap(),
      'health': ?health,
      'id': ?id,
      'instanceNo': ?instanceNo,
      'kernelPatch': ?kernelPatch,
      'kernelVersion': ?kernelVersion,
      'loadBalancerDetails': ?loadBalancerDetails?.toMap(),
      'location': ?location,
      'messageServerProperties': ?messageServerProperties?.toMap(),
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
            CentralServerVmDetailsResponse,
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
      enqueueReplicationServerProperties: pulumi.decodeNullableObject(
        map['enqueueReplicationServerProperties'],
        EnqueueReplicationServerPropertiesResponse.fromMap,
      ),
      enqueueServerProperties: pulumi.decodeNullableObject(
        map['enqueueServerProperties'],
        EnqueueServerPropertiesResponse.fromMap,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        SAPVirtualInstanceErrorResponse.fromMap,
      ),
      gatewayServerProperties: pulumi.decodeNullableObject(
        map['gatewayServerProperties'],
        GatewayServerPropertiesResponse.fromMap,
      ),
      health: pulumi.decodeOptional(map['health'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceNo: pulumi.decodeOptional(map['instanceNo'], pulumi.decodeString),
      kernelPatch: pulumi.decodeOptional(
        map['kernelPatch'],
        pulumi.decodeString,
      ),
      kernelVersion: pulumi.decodeOptional(
        map['kernelVersion'],
        pulumi.decodeString,
      ),
      loadBalancerDetails: pulumi.decodeNullableObject(
        map['loadBalancerDetails'],
        LoadBalancerDetailsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      messageServerProperties: pulumi.decodeNullableObject(
        map['messageServerProperties'],
        MessageServerPropertiesResponse.fromMap,
      ),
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
        (value) => pulumi.decodeObjectList(
          value,
          CentralServerVmDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
