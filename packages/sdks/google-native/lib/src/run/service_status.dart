// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addressable.dart';
import 'google_cloud_run_v1_condition.dart';
import 'traffic_target.dart';

/// The current state of the Service. Output only.
class const ServiceStatus({
  /// Similar to url, information on where the service is available on HTTP.
  final pulumi.Input<Addressable?>? address,

  /// Conditions communicate information about ongoing/complete reconciliation processes that bring the `spec` inline with the observed state of the world. Service-specific conditions include: * `ConfigurationsReady`: `True` when the underlying Configuration is ready. * `RoutesReady`: `True` when the underlying Route is ready. * `Ready`: `True` when all underlying resources are ready.
  final pulumi.Input<List<GoogleCloudRunV1Condition>?>? conditions,

  /// Name of the last revision that was created from this Service's Configuration. It might not be ready yet, for that use LatestReadyRevisionName.
  final pulumi.Input<String?>? latestCreatedRevisionName,

  /// Name of the latest Revision from this Service's Configuration that has had its `Ready` condition become `True`.
  final pulumi.Input<String?>? latestReadyRevisionName,

  /// Returns the generation last seen by the system. Clients polling for completed reconciliation should poll until observedGeneration = metadata.generation and the Ready condition's status is True or False.
  final pulumi.Input<int?>? observedGeneration,

  /// Holds the configured traffic distribution. These entries will always contain RevisionName references. When ConfigurationName appears in the spec, this will hold the LatestReadyRevisionName that we last observed.
  final pulumi.Input<List<TrafficTarget>?>? traffic,

  /// URL that will distribute traffic over the provided traffic targets. It generally has the form `https://{route-hash}-{project-hash}-{cluster-level-suffix}.a.run.app`
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            Addressable,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudRunV1Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV1Condition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'latestCreatedRevisionName': ?latestCreatedRevisionName,
      'latestReadyRevisionName': ?latestReadyRevisionName,
      'observedGeneration': ?observedGeneration,
      'traffic':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficTarget>,
            List<Map<String, dynamic>>
          >(
            traffic,
            (value) =>
                pulumi.Input.encodeList<TrafficTarget, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        Addressable.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GoogleCloudRunV1Condition.fromMap),
      ),
      latestCreatedRevisionName: pulumi.decodeOptionalInput(
        map['latestCreatedRevisionName'],
        pulumi.decodeString,
      ),
      latestReadyRevisionName: pulumi.decodeOptionalInput(
        map['latestReadyRevisionName'],
        pulumi.decodeString,
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      traffic: pulumi.decodeOptionalInput(
        map['traffic'],
        (value) => pulumi.decodeObjectList(value, TrafficTarget.fromMap),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
