// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerPoolFilter({
  /// The ID of the Monitor to use for checking the health of origins within this pool.
  final pulumi.Input<String?>? monitor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'monitor': ?monitor};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitor: pulumi.decodeOptionalInput(map['monitor'], pulumi.decodeString),
    );
  }
}
