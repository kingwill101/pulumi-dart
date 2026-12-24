// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_source_attachment_traffic_source.dart';

/// {@template pulumi_autoscaling_traffic_source_attachment_traffic_source_attachment_args_doc}
/// The set of arguments for TrafficSourceAttachment.
/// {@endtemplate}
/// {@macro pulumi_autoscaling_traffic_source_attachment_traffic_source_attachment_args_doc}
class const TrafficSourceAttachmentArgs({
  /// The name of the Auto Scaling group.
  required final pulumi.Input<String> autoscalingGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The unique identifiers of a traffic sources.
  final pulumi.Input<TrafficSourceAttachmentTrafficSource?>? trafficSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroupName': autoscalingGroupName,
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
      autoscalingGroupName: pulumi.decodeInput(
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
