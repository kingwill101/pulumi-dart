// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'resource_status_response.dart';
import 'system_data_response.dart';
import 'vicredential_response.dart';

/// Result data returned by getVCenter.
class const GetVCenterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the connection status to the vCenter.
  final String? connectionStatus,

  /// Username / Password Credentials to connect to vcenter.
  final VICredentialResponse? credentials,

  /// Gets the name of the corresponding resource in Kubernetes.
  final String? customResourceName,

  /// Gets or sets the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Gets or sets the FQDN/IPAddress of the vCenter.
  final String? fqdn,

  /// Gets or sets the Id.
  final String? id,

  /// Gets or sets the instance UUID of the vCenter.
  final String? instanceUuid,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// Gets or sets the location.
  final String? location,

  /// Gets or sets the name.
  final String? name,

  /// Gets or sets the port of the vCenter.
  final int? port,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// The resource status information.
  final List<ResourceStatusResponse>? statuses,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Gets or sets the Resource tags.
  final Map<String, String>? tags,

  /// Gets or sets the type of the resource.
  final String? type,

  /// Gets or sets a unique identifier for this resource.
  final String? uuid,

  /// Gets or sets the version of the vCenter.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectionStatus': ?connectionStatus,
      'credentials': ?credentials?.toMap(),
      'customResourceName': ?customResourceName,
      'extendedLocation': ?extendedLocation?.toMap(),
      'fqdn': ?fqdn,
      'id': ?id,
      'instanceUuid': ?instanceUuid,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionStatus: pulumi.decodeOptional(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        VICredentialResponse.fromMap,
      ),
      customResourceName: pulumi.decodeOptional(
        map['customResourceName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceUuid: pulumi.decodeOptional(
        map['instanceUuid'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceStatusResponse.fromMap),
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
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
