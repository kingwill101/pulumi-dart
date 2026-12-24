// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersEventbridgeEventBusParameters({
  /// Free-form string, with a maximum of 128 characters, used to decide what fields to expect in the event detail.
  final pulumi.Input<String?>? detailType,

  /// URL subdomain of the endpoint. For example, if the URL for Endpoint is https://abcde.veo.endpoints.event.amazonaws.com, then the EndpointId is abcde.veo.
  final pulumi.Input<String?>? endpointId,

  /// List of AWS resources, identified by ARN, which the event primarily concerns. Any number, including zero, may be present.
  final pulumi.Input<List<String>?>? resources,

  /// Source of the event. Maximum length of 256.
  final pulumi.Input<String?>? source,

  /// Time stamp of the event, per RFC3339. If no time stamp is provided, the time stamp of the PutEvents call is used. This is the JSON path to the field in the event e.g. $.detail.timestamp
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailType': ?detailType,
      'endpointId': ?endpointId,
      'resources': ?resources,
      'source': ?source,
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailType: pulumi.decodeOptionalInput(
        map['detailType'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
