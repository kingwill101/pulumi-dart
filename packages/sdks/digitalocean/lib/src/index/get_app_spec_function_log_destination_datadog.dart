// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecFunctionLogDestinationDatadog({
  /// Datadog API key.
  required final pulumi.Input<String> apiKey,

  /// OpenSearch API Endpoint. Only HTTPS is supported. Format: https://&lt;host&gt;:&lt;port&gt;.
  final pulumi.Input<String?>? endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiKey': apiKey, 'endpoint': ?endpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
