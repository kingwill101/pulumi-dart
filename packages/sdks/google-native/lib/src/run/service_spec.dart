// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_template.dart';
import 'traffic_target.dart';

/// ServiceSpec holds the desired state of the Route (from the client), which is used to manipulate the underlying Route and Configuration(s).
class const ServiceSpec({
  /// Holds the latest specification for the Revision to be stamped out.
  final pulumi.Input<RevisionTemplate?>? template,

  /// Specifies how to distribute traffic over a collection of Knative Revisions and Configurations to the Service's main URL.
  final pulumi.Input<List<TrafficTarget>?>? traffic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'traffic':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficTarget>,
            List<Map<String, dynamic>>
          >(
            traffic,
            (value) =>
                pulumi.Input.encodeList<TrafficTarget, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        RevisionTemplate.fromMap,
      ),
      traffic: pulumi.decodeOptionalInput(
        map['traffic'],
        (value) => pulumi.decodeObjectList(value, TrafficTarget.fromMap),
      ),
    );
  }
}
