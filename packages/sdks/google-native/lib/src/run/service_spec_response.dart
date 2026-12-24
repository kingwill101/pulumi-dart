// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_template_response.dart';
import 'traffic_target_response.dart';

/// ServiceSpec holds the desired state of the Route (from the client), which is used to manipulate the underlying Route and Configuration(s).
class const ServiceSpecResponse({
  /// Holds the latest specification for the Revision to be stamped out.
  required final pulumi.Input<RevisionTemplateResponse> template,

  /// Specifies how to distribute traffic over a collection of Knative Revisions and Configurations to the Service's main URL.
  required final pulumi.Input<List<TrafficTargetResponse>> traffic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'template':
          pulumi.Input.mapInputValue<
            RevisionTemplateResponse,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'traffic':
          pulumi.Input.mapInputValue<
            List<TrafficTargetResponse>,
            List<Map<String, dynamic>>
          >(
            traffic,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficTargetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      template: pulumi.decodeObjectInput(
        map['template'],
        RevisionTemplateResponse.fromMap,
      ),
      traffic: pulumi.decodeInput(
        map['traffic'],
        (value) =>
            pulumi.decodeObjectList(value, TrafficTargetResponse.fromMap),
      ),
    );
  }
}
