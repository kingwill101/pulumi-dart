// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the node access related settings for the bare metal user cluster.
class const BareMetalNodeAccessConfig({
  /// LoginUser is the user name used to access node machines. It defaults to "root" if not set.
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
