// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersGroupInfo({
  /// The output type of the delegated group info.
  /// Possible values are: `PROTOBUF`, `JSON`, `NONE`.
  final pulumi.Input<String?>? outputType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'outputType': ?outputType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputType: pulumi.decodeOptionalInput(
        map['outputType'],
        pulumi.decodeString,
      ),
    );
  }
}
