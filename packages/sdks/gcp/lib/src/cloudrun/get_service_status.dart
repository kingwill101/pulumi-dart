// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_status_condition.dart';
import 'get_service_status_traffic.dart';

class const GetServiceStatus({
  /// Array of observed Service Conditions, indicating the current ready state of the service.
  required final pulumi.Input<List<GetServiceStatusCondition>> conditions,

  /// From ConfigurationStatus. LatestCreatedRevisionName is the last revision that was created
  /// from this Service's Configuration. It might not be ready yet, for that use
  /// LatestReadyRevisionName.
  required final pulumi.Input<String> latestCreatedRevisionName,

  /// From ConfigurationStatus. LatestReadyRevisionName holds the name of the latest Revision
  /// stamped out from this Service's Configuration that has had its "Ready" condition become
  /// "True".
  required final pulumi.Input<String> latestReadyRevisionName,

  /// ObservedGeneration is the 'Generation' of the Route that was last processed by the
  /// controller.
  ///
  /// Clients polling for completed reconciliation should poll until observedGeneration =
  /// metadata.generation and the Ready condition's status is True or False.
  required final pulumi.Input<int> observedGeneration,

  /// Traffic specifies how to distribute traffic over a collection of Knative Revisions
  /// and Configurations
  required final pulumi.Input<List<GetServiceStatusTraffic>> traffics,

  /// From RouteStatus. URL holds the url that will distribute traffic over the provided traffic
  /// targets. It generally has the form
  /// https://{route-hash}-{project-hash}-{cluster-level-suffix}.a.run.app
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetServiceStatusCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceStatusCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'latestCreatedRevisionName': latestCreatedRevisionName,
      'latestReadyRevisionName': latestReadyRevisionName,
      'observedGeneration': observedGeneration,
      'traffics':
          pulumi.Input.mapInputValue<
            List<GetServiceStatusTraffic>,
            List<Map<String, dynamic>>
          >(
            traffics,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceStatusTraffic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceStatusCondition.fromMap),
      ),
      latestCreatedRevisionName: pulumi.decodeInput(
        map['latestCreatedRevisionName'],
        pulumi.decodeString,
      ),
      latestReadyRevisionName: pulumi.decodeInput(
        map['latestReadyRevisionName'],
        pulumi.decodeString,
      ),
      observedGeneration: pulumi.decodeInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      traffics: pulumi.decodeInput(
        map['traffics'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceStatusTraffic.fromMap),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
