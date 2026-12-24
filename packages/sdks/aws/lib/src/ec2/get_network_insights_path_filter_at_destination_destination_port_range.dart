// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInsightsPathFilterAtDestinationDestinationPortRange({
  required final pulumi.Input<int> fromPort,
  required final pulumi.Input<int> toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fromPort': fromPort, 'toPort': toPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      toPort: pulumi.decodeInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
