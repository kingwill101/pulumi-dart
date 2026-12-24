// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_response.dart';
import 'init_container_response.dart';
import 'scale_response.dart';
import 'service_bind_response.dart';
import 'volume_response.dart';

/// Container App versioned application definition.
/// Defines the desired state of an immutable revision.
/// Any changes to this section Will result in a new revision being created
class const TemplateResponse({
  /// List of container definitions for the Container App.
  final pulumi.Input<List<ContainerResponse>?>? containers,

  /// List of specialized containers that run before app containers.
  final pulumi.Input<List<InitContainerResponse>?>? initContainers,

  /// User friendly suffix that is appended to the revision name
  final pulumi.Input<String?>? revisionSuffix,

  /// Scaling properties for the Container App.
  final pulumi.Input<ScaleResponse?>? scale,

  /// List of container app services bound to the app
  final pulumi.Input<List<ServiceBindResponse>?>? serviceBinds,

  /// Optional duration in seconds the Container App Instance needs to terminate gracefully. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). If this value is nil, the default grace period will be used instead. Set this value longer than the expected cleanup time for your process. Defaults to 30 seconds.
  final pulumi.Input<double?>? terminationGracePeriodSeconds,

  /// List of volume definitions for the Container App.
  final pulumi.Input<List<VolumeResponse>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerResponse>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<InitContainerResponse>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  InitContainerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revisionSuffix': ?revisionSuffix,
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleResponse,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
      'serviceBinds':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceBindResponse>,
            List<Map<String, dynamic>>
          >(
            serviceBinds,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceBindResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'terminationGracePeriodSeconds': ?terminationGracePeriodSeconds,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, ContainerResponse.fromMap),
      ),
      initContainers: pulumi.decodeOptionalInput(
        map['initContainers'],
        (value) =>
            pulumi.decodeObjectList(value, InitContainerResponse.fromMap),
      ),
      revisionSuffix: pulumi.decodeOptionalInput(
        map['revisionSuffix'],
        pulumi.decodeString,
      ),
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        ScaleResponse.fromMap,
      ),
      serviceBinds: pulumi.decodeOptionalInput(
        map['serviceBinds'],
        (value) => pulumi.decodeObjectList(value, ServiceBindResponse.fromMap),
      ),
      terminationGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['terminationGracePeriodSeconds'],
        pulumi.decodeNumber,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
    );
  }
}
