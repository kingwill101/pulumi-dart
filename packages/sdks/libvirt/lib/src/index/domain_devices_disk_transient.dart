// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskTransient({
  /// Indicates if the transient disk device shares backing storage with other devices.
  final pulumi.Input<String?>? shareBacking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'shareBacking': ?shareBacking};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareBacking: pulumi.decodeOptionalInput(
        map['shareBacking'],
        pulumi.decodeString,
      ),
    );
  }
}
