// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_state_change_reason.dart';
import 'cluster_state_enum_value.dart';
import 'cluster_timeline.dart';
import 'error_detail.dart';

/// Definition of ClusterStatus
class const EmrClusterStatus({
  /// &lt;p&gt;A list of tuples that provides information about the errors that caused a cluster to terminate. This structure can contain up to 10 different &lt;code&gt;ErrorDetail&lt;/code&gt; tuples.&lt;/p&gt;
  final pulumi.Input<List<ErrorDetail>?>? errorDetails,

  /// &lt;p&gt;The current state of the cluster.&lt;/p&gt;
  final pulumi.Input<ClusterStateEnumValue?>? state,

  /// &lt;p&gt;The reason for the cluster status change.&lt;/p&gt;
  final pulumi.Input<ClusterStateChangeReason?>? stateChangeReason,

  /// &lt;p&gt;A timeline that represents the status of a cluster over the lifetime of the cluster.&lt;/p&gt;
  final pulumi.Input<ClusterTimeline?>? timeline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorDetail>,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<ErrorDetail, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStateEnumValue,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'stateChangeReason':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStateChangeReason,
            Map<String, dynamic>
          >(stateChangeReason, (value) => value.toMap()),
      'timeline':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterTimeline,
            Map<String, dynamic>
          >(timeline, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeOptionalInput(
        map['errorDetails'],
        (value) => pulumi.decodeObjectList(value, ErrorDetail.fromMap),
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        ClusterStateEnumValue.fromMap,
      ),
      stateChangeReason: pulumi.decodeOptionalObjectInput(
        map['stateChangeReason'],
        ClusterStateChangeReason.fromMap,
      ),
      timeline: pulumi.decodeOptionalObjectInput(
        map['timeline'],
        ClusterTimeline.fromMap,
      ),
    );
  }
}
