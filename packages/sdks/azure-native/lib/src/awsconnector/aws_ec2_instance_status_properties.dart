// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_state.dart';
import 'instance_status_event.dart';
import 'instance_status_summary.dart';

/// Definition of awsEc2InstanceStatus
class const AwsEc2InstanceStatusProperties({
  /// &lt;p&gt;The Availability Zone of the instance.&lt;/p&gt;
  final pulumi.Input<String?>? availabilityZone,

  /// &lt;p&gt;Any scheduled events associated with the instance.&lt;/p&gt;
  final pulumi.Input<List<InstanceStatusEvent>?>? events,

  /// &lt;p&gt;The ID of the instance.&lt;/p&gt;
  final pulumi.Input<String?>? instanceId,

  /// &lt;p&gt;The intended state of the instance. &lt;a&gt;DescribeInstanceStatus&lt;/a&gt; requires that an instance be in the &lt;code&gt;running&lt;/code&gt; state.&lt;/p&gt;
  final pulumi.Input<InstanceState?>? instanceState,

  /// &lt;p&gt;Reports impaired functionality that stems from issues internal to the instance, such as impaired reachability.&lt;/p&gt;
  final pulumi.Input<InstanceStatusSummary?>? instanceStatus,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the Outpost.&lt;/p&gt;
  final pulumi.Input<String?>? outpostArn,

  /// &lt;p&gt;Reports impaired functionality that stems from issues related to the systems that support an instance, such as hardware failures and network connectivity problems.&lt;/p&gt;
  final pulumi.Input<InstanceStatusSummary?>? systemStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceStatusEvent>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceStatusEvent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceId': ?instanceId,
      'instanceState':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceState,
            Map<String, dynamic>
          >(instanceState, (value) => value.toMap()),
      'instanceStatus':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStatusSummary,
            Map<String, dynamic>
          >(instanceStatus, (value) => value.toMap()),
      'outpostArn': ?outpostArn,
      'systemStatus':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStatusSummary,
            Map<String, dynamic>
          >(systemStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectList(value, InstanceStatusEvent.fromMap),
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      instanceState: pulumi.decodeOptionalObjectInput(
        map['instanceState'],
        InstanceState.fromMap,
      ),
      instanceStatus: pulumi.decodeOptionalObjectInput(
        map['instanceStatus'],
        InstanceStatusSummary.fromMap,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      systemStatus: pulumi.decodeOptionalObjectInput(
        map['systemStatus'],
        InstanceStatusSummary.fromMap,
      ),
    );
  }
}
