// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_process_identifier_response.dart';
import 'business_process_mapping_item_response.dart';
import 'business_process_stage_response.dart';
import 'tracking_profile_definition_response.dart';

/// The properties of business process development artifact.
class const BusinessProcessDevelopmentArtifactPropertiesResponse({
  /// The business process mapping.
  final pulumi.Input<Map<String, BusinessProcessMappingItemResponse>?>?
  businessProcessMapping,

  /// The business process stages.
  final pulumi.Input<Map<String, BusinessProcessStageResponse>?>?
  businessProcessStages,

  /// The description of the business process.
  final pulumi.Input<String?>? description,

  /// The business process identifier.
  final pulumi.Input<BusinessProcessIdentifierResponse?>? identifier,

  /// The tracking profile for the business process.
  final pulumi.Input<Map<String, TrackingProfileDefinitionResponse>?>?
  trackingProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessProcessMapping':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, BusinessProcessMappingItemResponse>,
            Map<String, Map<String, dynamic>>
          >(
            businessProcessMapping,
            (value) =>
                pulumi.Input.encodeMapValues<
                  BusinessProcessMappingItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'businessProcessStages':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, BusinessProcessStageResponse>,
            Map<String, Map<String, dynamic>>
          >(
            businessProcessStages,
            (value) =>
                pulumi.Input.encodeMapValues<
                  BusinessProcessStageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'identifier':
          ?pulumi.Input.mapOptionalInputValue<
            BusinessProcessIdentifierResponse,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'trackingProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TrackingProfileDefinitionResponse>,
            Map<String, Map<String, dynamic>>
          >(
            trackingProfiles,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TrackingProfileDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessProcessMapping: pulumi.decodeOptionalInput(
        map['businessProcessMapping'],
        (value) => pulumi.decodeObjectMap(
          value,
          BusinessProcessMappingItemResponse.fromMap,
        ),
      ),
      businessProcessStages: pulumi.decodeOptionalInput(
        map['businessProcessStages'],
        (value) =>
            pulumi.decodeObjectMap(value, BusinessProcessStageResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalObjectInput(
        map['identifier'],
        BusinessProcessIdentifierResponse.fromMap,
      ),
      trackingProfiles: pulumi.decodeOptionalInput(
        map['trackingProfiles'],
        (value) => pulumi.decodeObjectMap(
          value,
          TrackingProfileDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
