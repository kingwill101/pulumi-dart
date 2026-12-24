// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'ssh_public_key_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConsole.
class const GetConsoleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The more detailed status of the console.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// The indicator of whether the console access is enabled.
  final String? enabled,

  /// Resource ETag.
  final String? etag,

  /// The date and time after which the key will be disallowed access.
  final String? expiration,

  /// The extended location of the cluster manager associated with the cluster this virtual machine is created on.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The resource ID of the private link service that is used to provide virtual machine console access.
  final String? privateLinkServiceId,

  /// The provisioning state of the virtual machine console.
  final String? provisioningState,

  /// The SSH public key that will be provisioned for user access. The user is expected to have the corresponding SSH private key for logging in.
  final SshPublicKeyResponse? sshPublicKey,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique identifier for the virtual machine that is used to access the console.
  final String? virtualMachineAccessId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'enabled': ?enabled,
      'etag': ?etag,
      'expiration': ?expiration,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateLinkServiceId': ?privateLinkServiceId,
      'provisioningState': ?provisioningState,
      'sshPublicKey': ?sshPublicKey?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachineAccessId': ?virtualMachineAccessId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expiration: pulumi.decodeOptional(map['expiration'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateLinkServiceId: pulumi.decodeOptional(
        map['privateLinkServiceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sshPublicKey: pulumi.decodeNullableObject(
        map['sshPublicKey'],
        SshPublicKeyResponse.fromMap,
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
      virtualMachineAccessId: pulumi.decodeOptional(
        map['virtualMachineAccessId'],
        pulumi.decodeString,
      ),
    );
  }
}
