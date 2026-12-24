// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image_response.dart';
import 'extended_location_property_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDiagnosticService.
class GetDiagnosticServiceResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The frequency at which the data will be exported.
  final int? dataExportFrequencySeconds;

  /// Extended Location
  final ExtendedLocationPropertyResponse? extendedLocation;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The details of Diagnostic Service Docker Image.
  final ContainerImageResponse? image;

  /// The geo-location where the resource lives
  final String? location;

  /// The format for the logs generated.
  final String? logFormat;

  /// The format for the logs generated.
  final String? logLevel;

  /// The maximum data stored in MiB.
  final double? maxDataStorageSize;

  /// The port at which metrics is exposed.
  final int? metricsPort;

  /// The name of the resource
  final String? name;

  /// The destination to collect traces. Diagnostic service will push traces to this endpoint
  final String? openTelemetryTracesCollectorAddr;

  /// The status of the last operation.
  final String? provisioningState;

  /// Metric inactivity timeout.
  final int? staleDataTimeoutSeconds;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetDiagnosticServiceResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [dataExportFrequencySeconds] The frequency at which the data will be exported.
  /// [extendedLocation] Extended Location
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [image] The details of Diagnostic Service Docker Image.
  /// [location] The geo-location where the resource lives
  /// [logFormat] The format for the logs generated.
  /// [logLevel] The format for the logs generated.
  /// [maxDataStorageSize] The maximum data stored in MiB.
  /// [metricsPort] The port at which metrics is exposed.
  /// [name] The name of the resource
  /// [openTelemetryTracesCollectorAddr] The destination to collect traces. Diagnostic service will push traces to this endpoint
  /// [provisioningState] The status of the last operation.
  /// [staleDataTimeoutSeconds] Metric inactivity timeout.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    int? dataExportFrequencySeconds,
    this.extendedLocation,
    this.id,
    this.image,
    this.location,
    String? logFormat,
    String? logLevel,
    double? maxDataStorageSize,
    int? metricsPort,
    this.name,
    this.openTelemetryTracesCollectorAddr,
    this.provisioningState,
    int? staleDataTimeoutSeconds,
    this.systemData,
    this.tags,
    this.type,
  }) : dataExportFrequencySeconds = dataExportFrequencySeconds ?? 10,
       logFormat = logFormat ?? 'json',
       logLevel = logLevel ?? 'info',
       maxDataStorageSize = maxDataStorageSize ?? 16,
       metricsPort = metricsPort ?? 9600,
       staleDataTimeoutSeconds = staleDataTimeoutSeconds ?? 600;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataExportFrequencySeconds': ?dataExportFrequencySeconds,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'image': ?image?.toMap(),
      'location': ?location,
      'logFormat': ?logFormat,
      'logLevel': ?logLevel,
      'maxDataStorageSize': ?maxDataStorageSize,
      'metricsPort': ?metricsPort,
      'name': ?name,
      'openTelemetryTracesCollectorAddr': ?openTelemetryTracesCollectorAddr,
      'provisioningState': ?provisioningState,
      'staleDataTimeoutSeconds': ?staleDataTimeoutSeconds,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataExportFrequencySeconds: pulumi.decodeOptional(
        map['dataExportFrequencySeconds'],
        pulumi.decodeInt,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationPropertyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      image: pulumi.decodeNullableObject(
        map['image'],
        ContainerImageResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logFormat: pulumi.decodeOptional(map['logFormat'], pulumi.decodeString),
      logLevel: pulumi.decodeOptional(map['logLevel'], pulumi.decodeString),
      maxDataStorageSize: pulumi.decodeOptional(
        map['maxDataStorageSize'],
        pulumi.decodeNumber,
      ),
      metricsPort: pulumi.decodeOptional(map['metricsPort'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      openTelemetryTracesCollectorAddr: pulumi.decodeOptional(
        map['openTelemetryTracesCollectorAddr'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      staleDataTimeoutSeconds: pulumi.decodeOptional(
        map['staleDataTimeoutSeconds'],
        pulumi.decodeInt,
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
