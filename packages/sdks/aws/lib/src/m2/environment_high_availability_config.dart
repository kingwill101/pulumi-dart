// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentHighAvailabilityConfig({
  /// Desired number of instances for the Environment.
  required final pulumi.Input<int> desiredCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'desiredCapacity': desiredCapacity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredCapacity: pulumi.decodeInput(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
