// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_layer_automatic_response_timeouts.dart';

/// Input properties used for looking up and filtering ApplicationLayerAutomaticResponse resources.
class const ApplicationLayerAutomaticResponseState({
  /// One of `COUNT` or `BLOCK`
  final pulumi.Input<String?>? action,

  /// ARN of the resource to protect (CloudFront Distributions and ALBs only at this time).
  final pulumi.Input<String?>? resourceArn,
  final pulumi.Input<ApplicationLayerAutomaticResponseTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'resourceArn': ?resourceArn,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationLayerAutomaticResponseTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ApplicationLayerAutomaticResponseTimeouts.fromMap,
      ),
    );
  }
}
