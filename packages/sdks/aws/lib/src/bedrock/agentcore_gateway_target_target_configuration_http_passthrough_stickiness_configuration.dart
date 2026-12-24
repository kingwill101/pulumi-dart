// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationHttpPassthroughStickinessConfiguration({
  /// Additional headers to include in session affinity routing.
  final pulumi.Input<List<String>?>? compositeIdentifiers,

  /// Expression identifying where to extract the session identifier from the request (for example, `$context.header.x-session-id`).
  required final pulumi.Input<String> identifier,

  /// Session stickiness timeout, in seconds. Valid values range from 1 to 86400.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compositeIdentifiers': ?compositeIdentifiers,
      'identifier': identifier,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compositeIdentifiers: pulumi.decodeOptionalInput(
        map['compositeIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
