// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityGatewayApplicationUpstreamEgressPolicy({
  /// Required. List of regions where the application sends traffic to.
  required final pulumi.Input<List<String>> regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regions': regions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
