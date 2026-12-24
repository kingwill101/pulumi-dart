// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolNodeConfigWindowsNodeConfig({
  /// The OS Version of the windows nodepool.Values are OS_VERSION_UNSPECIFIED,OS_VERSION_LTSC2019 and OS_VERSION_LTSC2022
  final pulumi.Input<String?>? osversion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'osversion': ?osversion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osversion: pulumi.decodeOptionalInput(
        map['osversion'],
        pulumi.decodeString,
      ),
    );
  }
}
