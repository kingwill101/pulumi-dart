// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_source_attachment_traffic_source.dart';

/// Input properties used for looking up and filtering TrafficSourceAttachment resources.
class const TrafficSourceAttachmentState({
  /// The name of the Auto Scaling group.
  final pulumi.Input<String?>? autoscalingGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The unique identifiers of a traffic sources.
  final pulumi.Input<TrafficSourceAttachmentTrafficSource?>? trafficSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroupName': ?autoscalingGroupName,
      'region': ?region,
      'trafficSource':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficSourceAttachmentTrafficSource,
            Map<String, dynamic>
          >(trafficSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingGroupName: pulumi.decodeOptionalInput(
        map['autoscalingGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trafficSource: pulumi.decodeOptionalObjectInput(
        map['trafficSource'],
        TrafficSourceAttachmentTrafficSource.fromMap,
      ),
    );
  }
}
