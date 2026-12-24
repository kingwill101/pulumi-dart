// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingTrafficTargetSplit({
  /// The build that traffic is being routed to.
  required final pulumi.Input<String> build,

  /// The percentage of traffic to send to the build. Currently must be 100 or 0.
  required final pulumi.Input<int> percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'build': build, 'percent': percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeInput(map['build'], pulumi.decodeString),
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
    );
  }
}
