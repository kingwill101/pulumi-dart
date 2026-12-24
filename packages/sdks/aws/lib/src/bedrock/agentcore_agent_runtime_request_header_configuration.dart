// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeRequestHeaderConfiguration({
  /// List of HTTP request headers that are allowed to be passed through to the runtime.
  final pulumi.Input<List<String>?>? requestHeaderAllowlists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaderAllowlists': ?requestHeaderAllowlists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeaderAllowlists: pulumi.decodeOptionalInput(
        map['requestHeaderAllowlists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
