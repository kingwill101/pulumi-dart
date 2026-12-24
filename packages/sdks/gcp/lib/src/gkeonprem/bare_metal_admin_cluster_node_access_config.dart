// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterNodeAccessConfig({
  /// LoginUser is the user name used to access node machines.
  /// It defaults to "root" if not set.
  final pulumi.Input<String?>? loginUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loginUser': ?loginUser};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginUser: pulumi.decodeOptionalInput(
        map['loginUser'],
        pulumi.decodeString,
      ),
    );
  }
}
