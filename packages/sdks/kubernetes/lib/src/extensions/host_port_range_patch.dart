// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HostPortRange defines a range of host ports that will be enabled by a policy for pods to use.  It requires both the start and end to be defined. Deprecated: use HostPortRange from policy API Group instead.
class const HostPortRangePatch({
  /// max is the end of the range, inclusive.
  final pulumi.Input<int?>? max,

  /// min is the start of the range, inclusive.
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
