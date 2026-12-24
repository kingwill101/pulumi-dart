// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ClusterTimeline
class const ClusterTimelineResponse({
  /// &lt;p&gt;The creation date and time of the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? creationDateTime,

  /// &lt;p&gt;The date and time when the cluster was terminated.&lt;/p&gt;
  final pulumi.Input<String?>? endDateTime,

  /// &lt;p&gt;The date and time when the cluster was ready to run steps.&lt;/p&gt;
  final pulumi.Input<String?>? readyDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationDateTime': ?creationDateTime,
      'endDateTime': ?endDateTime,
      'readyDateTime': ?readyDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationDateTime: pulumi.decodeOptionalInput(
        map['creationDateTime'],
        pulumi.decodeString,
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      readyDateTime: pulumi.decodeOptionalInput(
        map['readyDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
