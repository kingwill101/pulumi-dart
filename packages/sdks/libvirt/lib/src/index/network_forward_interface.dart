// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkForwardInterface({
  /// Specifies the device for the forwarding interface.
  final pulumi.Input<String?>? dev,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dev': ?dev};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
    );
  }
}
