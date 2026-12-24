// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfacePortOptions({
  /// Sets whether the network port's traffic is isolated from others.
  final pulumi.Input<String?>? isolated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isolated': ?isolated};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isolated: pulumi.decodeOptionalInput(
        map['isolated'],
        pulumi.decodeString,
      ),
    );
  }
}
