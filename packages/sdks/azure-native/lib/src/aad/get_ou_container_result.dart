// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_account_response.dart';
import 'system_data_response.dart';

/// Result data returned by getOuContainer.
class const GetOuContainerResult({
  /// The list of container accounts
  final List<ContainerAccountResponse>? accounts,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The OuContainer name
  final String? containerId,

  /// The Deployment id
  final String? deploymentId,

  /// Distinguished Name of OuContainer instance
  final String? distinguishedName,

  /// The domain name of Domain Services.
  final String? domainName,

  /// Resource etag
  final String? etag,

  /// Resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// The current deployment or provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Status of OuContainer instance
  final String? serviceStatus,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Azure Active Directory tenant id
  final String? tenantId,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?switch (accounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContainerAccountResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'containerId': ?containerId,
      'deploymentId': ?deploymentId,
      'distinguishedName': ?distinguishedName,
      'domainName': ?domainName,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceStatus': ?serviceStatus,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptional(
        map['accounts'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerAccountResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerId: pulumi.decodeOptional(
        map['containerId'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      distinguishedName: pulumi.decodeOptional(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceStatus: pulumi.decodeOptional(
        map['serviceStatus'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
