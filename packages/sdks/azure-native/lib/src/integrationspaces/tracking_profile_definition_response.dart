// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_process_reference_response.dart';
import 'flow_tracking_definition_response.dart';

/// The tracking profile for the business process
class const TrackingProfileDefinitionResponse({
  /// The business process reference.
  final pulumi.Input<BusinessProcessReferenceResponse?>? businessProcess,

  /// The tracking definition schema uri.
  final pulumi.Input<String?>? schema,

  /// The tracking definitions.
  final pulumi.Input<Map<String, FlowTrackingDefinitionResponse>?>?
  trackingDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessProcess':
          ?pulumi.Input.mapOptionalInputValue<
            BusinessProcessReferenceResponse,
            Map<String, dynamic>
          >(businessProcess, (value) => value.toMap()),
      'schema': ?schema,
      'trackingDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, FlowTrackingDefinitionResponse>,
            Map<String, Map<String, dynamic>>
          >(
            trackingDefinitions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  FlowTrackingDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessProcess: pulumi.decodeOptionalObjectInput(
        map['businessProcess'],
        BusinessProcessReferenceResponse.fromMap,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      trackingDefinitions: pulumi.decodeOptionalInput(
        map['trackingDefinitions'],
        (value) => pulumi.decodeObjectMap(
          value,
          FlowTrackingDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
