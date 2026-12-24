// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queuing_configuration_patch.dart';

/// LimitResponse defines how to handle requests that can not be executed right now.
class const LimitResponsePatch({
  /// `queuing` holds the configuration parameters for queuing. This field may be non-empty only if `type` is `"Queue"`.
  final pulumi.Input<QueuingConfigurationPatch?>? queuing,

  /// `type` is "Queue" or "Reject". "Queue" means that requests that can not be executed upon arrival are held in a queue until they can be executed or a queuing limit is reached. "Reject" means that requests that can not be executed upon arrival are rejected. Required.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queuing':
          ?pulumi.Input.mapOptionalInputValue<
            QueuingConfigurationPatch,
            Map<String, dynamic>
          >(queuing, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queuing: pulumi.decodeOptionalObjectInput(
        map['queuing'],
        QueuingConfigurationPatch.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
