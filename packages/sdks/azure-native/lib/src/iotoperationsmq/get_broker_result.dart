// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_diagnostics_response.dart';
import 'cardinality_response.dart';
import 'cert_manager_cert_options_response.dart';
import 'container_image_response.dart';
import 'disk_backed_message_buffer_settings_response.dart';
import 'extended_location_property_response.dart';
import 'node_tolerations_response.dart';
import 'system_data_response.dart';

/// Result data returned by getBroker.
class GetBrokerResult {
  /// The details of Authentication Docker Image.
  final ContainerImageResponse? authImage;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The details of Broker Docker Image.
  final ContainerImageResponse? brokerImage;

  /// The details of Node Tolerations for Broker Pods.
  final NodeTolerationsResponse? brokerNodeTolerations;

  /// The cardinality details of the broker.
  final CardinalityResponse? cardinality;

  /// The diagnostic details of the broker deployment.
  final BrokerDiagnosticsResponse? diagnostics;

  /// The settings of the disk-backed message buffer.
  final DiskBackedMessageBufferSettingsResponse?
  diskBackedMessageBufferSettings;

  /// The setting to enable or disable encryption of internal Traffic.
  final bool? encryptInternalTraffic;

  /// Extended Location
  final ExtendedLocationPropertyResponse? extendedLocation;

  /// The details of Health Manager Docker Image.
  final ContainerImageResponse? healthManagerImage;

  /// The details of Node Tolerations for Health Manager Pods.
  final NodeTolerationsResponse? healthManagerNodeTolerations;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Details of the internal CA cert that will be used to secure communication between pods.
  final CertManagerCertOptionsResponse? internalCerts;

  /// The geo-location where the resource lives
  final String? location;

  /// Memory profile of broker.
  final String? memoryProfile;

  /// The Running Mode of the Broker Deployment.
  final String? mode;

  /// The name of the resource
  final String? name;

  /// The status of the last operation.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetBrokerResult].
  /// [authImage] The details of Authentication Docker Image.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [brokerImage] The details of Broker Docker Image.
  /// [brokerNodeTolerations] The details of Node Tolerations for Broker Pods.
  /// [cardinality] The cardinality details of the broker.
  /// [diagnostics] The diagnostic details of the broker deployment.
  /// [diskBackedMessageBufferSettings] The settings of the disk-backed message buffer.
  /// [encryptInternalTraffic] The setting to enable or disable encryption of internal Traffic.
  /// [extendedLocation] Extended Location
  /// [healthManagerImage] The details of Health Manager Docker Image.
  /// [healthManagerNodeTolerations] The details of Node Tolerations for Health Manager Pods.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [internalCerts] Details of the internal CA cert that will be used to secure communication between pods.
  /// [location] The geo-location where the resource lives
  /// [memoryProfile] Memory profile of broker.
  /// [mode] The Running Mode of the Broker Deployment.
  /// [name] The name of the resource
  /// [provisioningState] The status of the last operation.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.authImage,
    this.azureApiVersion,
    this.brokerImage,
    this.brokerNodeTolerations,
    this.cardinality,
    this.diagnostics,
    this.diskBackedMessageBufferSettings,
    bool? encryptInternalTraffic,
    this.extendedLocation,
    this.healthManagerImage,
    this.healthManagerNodeTolerations,
    this.id,
    this.internalCerts,
    this.location,
    String? memoryProfile,
    this.mode,
    this.name,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.type,
  }) : encryptInternalTraffic = encryptInternalTraffic ?? true,
       memoryProfile = memoryProfile ?? 'medium';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authImage': ?authImage?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'brokerImage': ?brokerImage?.toMap(),
      'brokerNodeTolerations': ?brokerNodeTolerations?.toMap(),
      'cardinality': ?cardinality?.toMap(),
      'diagnostics': ?diagnostics?.toMap(),
      'diskBackedMessageBufferSettings': ?diskBackedMessageBufferSettings
          ?.toMap(),
      'encryptInternalTraffic': ?encryptInternalTraffic,
      'extendedLocation': ?extendedLocation?.toMap(),
      'healthManagerImage': ?healthManagerImage?.toMap(),
      'healthManagerNodeTolerations': ?healthManagerNodeTolerations?.toMap(),
      'id': ?id,
      'internalCerts': ?internalCerts?.toMap(),
      'location': ?location,
      'memoryProfile': ?memoryProfile,
      'mode': ?mode,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authImage: pulumi.decodeNullableObject(
        map['authImage'],
        ContainerImageResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      brokerImage: pulumi.decodeNullableObject(
        map['brokerImage'],
        ContainerImageResponse.fromMap,
      ),
      brokerNodeTolerations: pulumi.decodeNullableObject(
        map['brokerNodeTolerations'],
        NodeTolerationsResponse.fromMap,
      ),
      cardinality: pulumi.decodeNullableObject(
        map['cardinality'],
        CardinalityResponse.fromMap,
      ),
      diagnostics: pulumi.decodeNullableObject(
        map['diagnostics'],
        BrokerDiagnosticsResponse.fromMap,
      ),
      diskBackedMessageBufferSettings: pulumi.decodeNullableObject(
        map['diskBackedMessageBufferSettings'],
        DiskBackedMessageBufferSettingsResponse.fromMap,
      ),
      encryptInternalTraffic: pulumi.decodeOptional(
        map['encryptInternalTraffic'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationPropertyResponse.fromMap,
      ),
      healthManagerImage: pulumi.decodeNullableObject(
        map['healthManagerImage'],
        ContainerImageResponse.fromMap,
      ),
      healthManagerNodeTolerations: pulumi.decodeNullableObject(
        map['healthManagerNodeTolerations'],
        NodeTolerationsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalCerts: pulumi.decodeNullableObject(
        map['internalCerts'],
        CertManagerCertOptionsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      memoryProfile: pulumi.decodeOptional(
        map['memoryProfile'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
