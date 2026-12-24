// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queuing_configuration.dart';

/// LimitResponse defines how to handle requests that can not be executed right now.
class const LimitResponse({
  /// `queuing` holds the configuration parameters for queuing. This field may be non-empty only if `type` is `"Queue"`.
  final pulumi.Input<QueuingConfiguration?>? queuing,

  /// `type` is "Queue" or "Reject". "Queue" means that requests that can not be executed upon arrival are held in a queue until they can be executed or a queuing limit is reached. "Reject" means that requests that can not be executed upon arrival are rejected. Required.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queuing':
          ?pulumi.Input.mapOptionalInputValue<
            QueuingConfiguration,
            Map<String, dynamic>
          >(queuing, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queuing: pulumi.decodeOptionalObjectInput(
        map['queuing'],
        QueuingConfiguration.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
