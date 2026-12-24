// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateDeviceInboundEndpointConfigurationSchemaRefs properties.
class const AkriConnectorTemplateDeviceInboundEndpointConfigurationSchemaRefsResponse({
  /// The additional configuration schema reference.
  final pulumi.Input<String?>? additionalConfigSchemaRef,

  /// The default configuration schema reference for datasets.
  final pulumi.Input<String?>? defaultDatasetConfigSchemaRef,

  /// The default configuration schema reference for events.
  final pulumi.Input<String?>? defaultEventsConfigSchemaRef,

  /// The default configuration schema reference for process control.
  final pulumi.Input<String?>? defaultProcessControlConfigSchemaRef,

  /// The default configuration schema reference for streams.
  final pulumi.Input<String?>? defaultStreamsConfigSchemaRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfigSchemaRef': ?additionalConfigSchemaRef,
      'defaultDatasetConfigSchemaRef': ?defaultDatasetConfigSchemaRef,
      'defaultEventsConfigSchemaRef': ?defaultEventsConfigSchemaRef,
      'defaultProcessControlConfigSchemaRef':
          ?defaultProcessControlConfigSchemaRef,
      'defaultStreamsConfigSchemaRef': ?defaultStreamsConfigSchemaRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfigSchemaRef: pulumi.decodeOptionalInput(
        map['additionalConfigSchemaRef'],
        pulumi.decodeString,
      ),
      defaultDatasetConfigSchemaRef: pulumi.decodeOptionalInput(
        map['defaultDatasetConfigSchemaRef'],
        pulumi.decodeString,
      ),
      defaultEventsConfigSchemaRef: pulumi.decodeOptionalInput(
        map['defaultEventsConfigSchemaRef'],
        pulumi.decodeString,
      ),
      defaultProcessControlConfigSchemaRef: pulumi.decodeOptionalInput(
        map['defaultProcessControlConfigSchemaRef'],
        pulumi.decodeString,
      ),
      defaultStreamsConfigSchemaRef: pulumi.decodeOptionalInput(
        map['defaultStreamsConfigSchemaRef'],
        pulumi.decodeString,
      ),
    );
  }
}
