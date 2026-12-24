// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activation_properties_response.dart';
import 'garbage_collection_properties_response.dart';
import 'logging_properties_response.dart';
import 'login_server_properties_response.dart';
import 'parent_properties_response.dart';
import 'status_detail_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectedRegistry.
class const GetConnectedRegistryResult({
  /// The activation properties of the connected registry.
  final ActivationPropertiesResponse? activation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of the ACR token resource IDs used to authenticate clients to the connected registry.
  final List<String>? clientTokenIds,

  /// The current connection state of the connected registry.
  final String? connectionState,

  /// The garbage collection properties of the connected registry.
  final GarbageCollectionPropertiesResponse? garbageCollection,

  /// The resource ID.
  final String? id,

  /// The last activity time of the connected registry.
  final String? lastActivityTime,

  /// The logging properties of the connected registry.
  final LoggingPropertiesResponse? logging,

  /// The login server properties of the connected registry.
  final LoginServerPropertiesResponse? loginServer,

  /// The mode of the connected registry resource that indicates the permissions of the registry.
  final String? mode,

  /// The name of the resource.
  final String? name,

  /// The list of notifications subscription information for the connected registry.
  final List<String>? notificationsList,

  /// The parent of the connected registry.
  final ParentPropertiesResponse? parent,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// The list of current statuses of the connected registry.
  final List<StatusDetailPropertiesResponse>? statusDetails,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,

  /// The current version of ACR runtime on the connected registry.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activation': ?activation?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'clientTokenIds': ?clientTokenIds,
      'connectionState': ?connectionState,
      'garbageCollection': ?garbageCollection?.toMap(),
      'id': ?id,
      'lastActivityTime': ?lastActivityTime,
      'logging': ?logging?.toMap(),
      'loginServer': ?loginServer?.toMap(),
      'mode': ?mode,
      'name': ?name,
      'notificationsList': ?notificationsList,
      'parent': ?parent?.toMap(),
      'provisioningState': ?provisioningState,
      'statusDetails': ?switch (statusDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StatusDetailPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activation: pulumi.decodeNullableObject(
        map['activation'],
        ActivationPropertiesResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientTokenIds: pulumi.decodeOptional(
        map['clientTokenIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionState: pulumi.decodeOptional(
        map['connectionState'],
        pulumi.decodeString,
      ),
      garbageCollection: pulumi.decodeNullableObject(
        map['garbageCollection'],
        GarbageCollectionPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastActivityTime: pulumi.decodeOptional(
        map['lastActivityTime'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeNullableObject(
        map['logging'],
        LoggingPropertiesResponse.fromMap,
      ),
      loginServer: pulumi.decodeNullableObject(
        map['loginServer'],
        LoginServerPropertiesResponse.fromMap,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationsList: pulumi.decodeOptional(
        map['notificationsList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parent: pulumi.decodeNullableObject(
        map['parent'],
        ParentPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      statusDetails: pulumi.decodeOptional(
        map['statusDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusDetailPropertiesResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
