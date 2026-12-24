// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingTrafficCurrentSplit({
  /// The build that traffic is being routed to.
  final pulumi.Input<String?>? build,

  /// The percentage of traffic to send to the build. Currently must be 100 or 0.
  final pulumi.Input<int?>? percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'build': ?build, 'percent': ?percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeOptionalInput(map['build'], pulumi.decodeString),
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
    );
  }
}
