// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainSingleSignOn({
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? userAssignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'userAssignment': ?userAssignment};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignment: pulumi.decodeOptionalInput(
        map['userAssignment'],
        pulumi.decodeString,
      ),
    );
  }
}
