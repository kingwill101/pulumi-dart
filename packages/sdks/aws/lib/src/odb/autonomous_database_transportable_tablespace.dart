// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseTransportableTablespace({
  /// URL of the transportable tablespace bundle.
  final pulumi.Input<String?>? ttsBundleUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ttsBundleUrl': ?ttsBundleUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ttsBundleUrl: pulumi.decodeOptionalInput(
        map['ttsBundleUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
