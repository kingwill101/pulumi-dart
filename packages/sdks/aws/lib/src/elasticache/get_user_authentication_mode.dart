// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserAuthenticationMode({
  final pulumi.Input<int?>? passwordCount,
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'passwordCount': ?passwordCount, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordCount: pulumi.decodeOptionalInput(
        map['passwordCount'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
