// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_status_condition.dart';
import 'service_status_traffic.dart';

class const ServiceStatus({
  /// (Output)
  /// Array of observed Service Conditions, indicating the current ready state of the service.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceStatusCondition>?>? conditions,

  /// (Output)
  /// From ConfigurationStatus. LatestCreatedRevisionName is the last revision that was created
  /// from this Service's Configuration. It might not be ready yet, for that use
  /// LatestReadyRevisionName.
  final pulumi.Input<String?>? latestCreatedRevisionName,

  /// (Output)
  /// From ConfigurationStatus. LatestReadyRevisionName holds the name of the latest Revision
  /// stamped out from this Service's Configuration that has had its "Ready" condition become
  /// "True".
  final pulumi.Input<String?>? latestReadyRevisionName,

  /// (Output)
  /// ObservedGeneration is the 'Generation' of the Route that was last processed by the
  /// controller.
  /// Clients polling for completed reconciliation should poll until observedGeneration =
  /// metadata.generation and the Ready condition's status is True or False.
  final pulumi.Input<int?>? observedGeneration,

  /// Traffic specifies how to distribute traffic over a collection of Knative Revisions
  /// and Configurations
  /// Structure is documented below.
  final pulumi.Input<List<ServiceStatusTraffic>?>? traffics,

  /// (Output)
  /// URL displays the URL for accessing tagged traffic targets. URL is displayed in status,
  /// and is disallowed on spec. URL must contain a scheme (e.g. http://) and a hostname,
  /// but may not contain anything else (e.g. basic auth, url path, etc.)
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceStatusCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceStatusCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'latestCreatedRevisionName': ?latestCreatedRevisionName,
      'latestReadyRevisionName': ?latestReadyRevisionName,
      'observedGeneration': ?observedGeneration,
      'traffics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceStatusTraffic>,
            List<Map<String, dynamic>>
          >(
            traffics,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceStatusTraffic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceStatusCondition.fromMap),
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
      traffics: pulumi.decodeOptionalInput(
        map['traffics'],
        (value) => pulumi.decodeObjectList(value, ServiceStatusTraffic.fromMap),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
