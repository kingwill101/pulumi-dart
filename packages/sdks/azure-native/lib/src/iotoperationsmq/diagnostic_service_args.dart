// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image.dart';
import 'extended_location_property.dart';

/// {@template pulumi_iotoperationsmq_diagnostic_service_args_doc}
/// The set of arguments for DiagnosticService.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_diagnostic_service_args_doc}
class DiagnosticServiceArgs {
  /// The frequency at which the data will be exported.
  final pulumi.Input<int?>? dataExportFrequencySeconds;

  /// Name of MQ diagnostic resource
  final pulumi.Input<String?>? diagnosticServiceName;

  /// Extended Location
  final pulumi.Input<ExtendedLocationProperty> extendedLocation;

  /// The details of Diagnostic Service Docker Image.
  final pulumi.Input<ContainerImage> image;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The format for the logs generated.
  final pulumi.Input<String?>? logFormat;

  /// The format for the logs generated.
  final pulumi.Input<String?>? logLevel;

  /// The maximum data stored in MiB.
  final pulumi.Input<double?>? maxDataStorageSize;

  /// The port at which metrics is exposed.
  final pulumi.Input<int?>? metricsPort;

  /// Name of MQ resource
  final pulumi.Input<String> mqName;

  /// The destination to collect traces. Diagnostic service will push traces to this endpoint
  final pulumi.Input<String?>? openTelemetryTracesCollectorAddr;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Metric inactivity timeout.
  final pulumi.Input<int?>? staleDataTimeoutSeconds;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [DiagnosticServiceArgs].
  /// [dataExportFrequencySeconds] The frequency at which the data will be exported.
  /// [diagnosticServiceName] Name of MQ diagnostic resource
  /// [extendedLocation] Extended Location
  /// [image] The details of Diagnostic Service Docker Image.
  /// [location] The geo-location where the resource lives
  /// [logFormat] The format for the logs generated.
  /// [logLevel] The format for the logs generated.
  /// [maxDataStorageSize] The maximum data stored in MiB.
  /// [metricsPort] The port at which metrics is exposed.
  /// [mqName] Name of MQ resource
  /// [openTelemetryTracesCollectorAddr] The destination to collect traces. Diagnostic service will push traces to this endpoint
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [staleDataTimeoutSeconds] Metric inactivity timeout.
  /// [tags] Resource tags.
  new({
    pulumi.Input<int?>? dataExportFrequencySeconds,
    this.diagnosticServiceName,
    required this.extendedLocation,
    required this.image,
    this.location,
    pulumi.Input<String?>? logFormat,
    pulumi.Input<String?>? logLevel,
    pulumi.Input<double?>? maxDataStorageSize,
    pulumi.Input<int?>? metricsPort,
    required this.mqName,
    this.openTelemetryTracesCollectorAddr,
    required this.resourceGroupName,
    pulumi.Input<int?>? staleDataTimeoutSeconds,
    this.tags,
  }) : dataExportFrequencySeconds =
           dataExportFrequencySeconds ?? pulumi.Input.fromValue(10),
       logFormat = logFormat ?? pulumi.Input.fromValue('json'),
       logLevel = logLevel ?? pulumi.Input.fromValue('info'),
       maxDataStorageSize = maxDataStorageSize ?? pulumi.Input.fromValue(16),
       metricsPort = metricsPort ?? pulumi.Input.fromValue(9600),
       staleDataTimeoutSeconds =
           staleDataTimeoutSeconds ?? pulumi.Input.fromValue(600);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExportFrequencySeconds': ?dataExportFrequencySeconds,
      'diagnosticServiceName': ?diagnosticServiceName,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'image': pulumi.Input.mapInputValue<ContainerImage, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
      'location': ?location,
      'logFormat': ?logFormat,
      'logLevel': ?logLevel,
      'maxDataStorageSize': ?maxDataStorageSize,
      'metricsPort': ?metricsPort,
      'mqName': mqName,
      'openTelemetryTracesCollectorAddr': ?openTelemetryTracesCollectorAddr,
      'resourceGroupName': resourceGroupName,
      'staleDataTimeoutSeconds': ?staleDataTimeoutSeconds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExportFrequencySeconds: pulumi.decodeOptionalInput(
        map['dataExportFrequencySeconds'],
        pulumi.decodeInt,
      ),
      diagnosticServiceName: pulumi.decodeOptionalInput(
        map['diagnosticServiceName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      image: pulumi.decodeObjectInput(map['image'], ContainerImage.fromMap),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeOptionalInput(
        map['logFormat'],
        pulumi.decodeString,
      ),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
      maxDataStorageSize: pulumi.decodeOptionalInput(
        map['maxDataStorageSize'],
        pulumi.decodeNumber,
      ),
      metricsPort: pulumi.decodeOptionalInput(
        map['metricsPort'],
        pulumi.decodeInt,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      openTelemetryTracesCollectorAddr: pulumi.decodeOptionalInput(
        map['openTelemetryTracesCollectorAddr'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staleDataTimeoutSeconds: pulumi.decodeOptionalInput(
        map['staleDataTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
