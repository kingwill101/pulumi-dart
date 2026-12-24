// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationConfigAllowedPort({
  /// Starting port number for the current range of ports. Valid ports are 22, 80, and ports within the range 1024-65535.
  final pulumi.Input<int?>? first,

  /// Ending port number for the current range of ports. Valid ports are 22, 80, and ports within the range 1024-65535.
  final pulumi.Input<int?>? last,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'first': ?first, 'last': ?last};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      first: pulumi.decodeOptionalInput(map['first'], pulumi.decodeInt),
      last: pulumi.decodeOptionalInput(map['last'], pulumi.decodeInt),
    );
  }
}
