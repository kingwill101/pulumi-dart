// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Port range details
class const EndpointRangeDescriptionResponse({
  /// End port of a range of ports
  required final pulumi.Input<int> endPort,

  /// Starting port of a range of ports
  required final pulumi.Input<int> startPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endPort': endPort, 'startPort': startPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endPort: pulumi.decodeInput(map['endPort'], pulumi.decodeInt),
      startPort: pulumi.decodeInput(map['startPort'], pulumi.decodeInt),
    );
  }
}
