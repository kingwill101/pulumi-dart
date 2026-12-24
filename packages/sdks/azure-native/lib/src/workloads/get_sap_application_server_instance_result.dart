// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_server_vm_details_response.dart';
import 'load_balancer_details_response.dart';
import 'sapvirtual_instance_error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSapApplicationServerInstance.
class const GetSapApplicationServerInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Application server instance dispatcher status.
  final String? dispatcherStatus,

  /// Defines the Application Instance errors.
  final SAPVirtualInstanceErrorResponse? errors,

  /// Application server instance gateway Port.
  final double? gatewayPort,

  /// Defines the health of SAP Instances.
  final String? health,

  /// Application server instance SAP hostname.
  final String? hostname,

  /// Application server instance ICM HTTP Port.
  final double? icmHttpPort,

  /// Application server instance ICM HTTPS Port.
  final double? icmHttpsPort,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Application server Instance Number.
  final String? instanceNo,

  /// Application server instance SAP IP Address.
  final String? ipAddress,

  /// Application server instance SAP Kernel Patch level.
  final String? kernelPatch,

  /// Application server instance SAP Kernel Version.
  final String? kernelVersion,

  /// The Load Balancer details such as LoadBalancer ID attached to Application Server Virtual Machines
  final LoadBalancerDetailsResponse? loadBalancerDetails,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Defines the SAP Instance status.
  final String? status,

  /// Application server Subnet.
  final String? subnet,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The list of virtual machines.
  final List<ApplicationServerVmDetailsResponse>? vmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dispatcherStatus': ?dispatcherStatus,
      'errors': ?errors?.toMap(),
      'gatewayPort': ?gatewayPort,
      'health': ?health,
      'hostname': ?hostname,
      'icmHttpPort': ?icmHttpPort,
      'icmHttpsPort': ?icmHttpsPort,
      'id': ?id,
      'instanceNo': ?instanceNo,
      'ipAddress': ?ipAddress,
      'kernelPatch': ?kernelPatch,
      'kernelVersion': ?kernelVersion,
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
            ApplicationServerVmDetailsResponse,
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
      dispatcherStatus: pulumi.decodeOptional(
        map['dispatcherStatus'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        SAPVirtualInstanceErrorResponse.fromMap,
      ),
      gatewayPort: pulumi.decodeOptional(
        map['gatewayPort'],
        pulumi.decodeNumber,
      ),
      health: pulumi.decodeOptional(map['health'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      icmHttpPort: pulumi.decodeOptional(
        map['icmHttpPort'],
        pulumi.decodeNumber,
      ),
      icmHttpsPort: pulumi.decodeOptional(
        map['icmHttpsPort'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceNo: pulumi.decodeOptional(map['instanceNo'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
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
          ApplicationServerVmDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
