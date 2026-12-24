// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v1_condition_response.dart';
import 'resource_record_response.dart';

/// The current state of the Domain Mapping.
class const DomainMappingStatusResponse({
  /// Array of observed DomainMappingConditions, indicating the current state of the DomainMapping.
  required final pulumi.Input<List<GoogleCloudRunV1ConditionResponse>>
  conditions,

  /// The name of the route that the mapping currently points to.
  required final pulumi.Input<String> mappedRouteName,

  /// ObservedGeneration is the 'Generation' of the DomainMapping that was last processed by the controller. Clients polling for completed reconciliation should poll until observedGeneration = metadata.generation and the Ready condition's status is True or False.
  required final pulumi.Input<int> observedGeneration,

  /// The resource records required to configure this domain mapping. These records must be added to the domain's DNS configuration in order to serve the application via this domain mapping.
  required final pulumi.Input<List<ResourceRecordResponse>> resourceRecords,

  /// Optional. Not supported by Cloud Run.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV1ConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV1ConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mappedRouteName': mappedRouteName,
      'observedGeneration': observedGeneration,
      'resourceRecords':
          pulumi.Input.mapInputValue<
            List<ResourceRecordResponse>,
            List<Map<String, dynamic>>
          >(
            resourceRecords,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRecordResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV1ConditionResponse.fromMap,
        ),
      ),
      mappedRouteName: pulumi.decodeInput(
        map['mappedRouteName'],
        pulumi.decodeString,
      ),
      observedGeneration: pulumi.decodeInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      resourceRecords: pulumi.decodeInput(
        map['resourceRecords'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceRecordResponse.fromMap),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
