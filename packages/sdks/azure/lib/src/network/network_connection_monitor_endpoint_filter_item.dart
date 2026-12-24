// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkConnectionMonitorEndpointFilterItem({
  /// The address of the filter item.
  final pulumi.Input<String?>? address,

  /// The type of items included in the filter. Possible values are `AgentAddress`. Defaults to `AgentAddress`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
