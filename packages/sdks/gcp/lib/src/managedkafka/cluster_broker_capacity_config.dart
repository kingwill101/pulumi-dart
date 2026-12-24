// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBrokerCapacityConfig({
  /// The disk to provision for each broker in Gibibytes. Minimum: 100 GiB.
  final pulumi.Input<String?>? diskSizeGib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskSizeGib': ?diskSizeGib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGib: pulumi.decodeOptionalInput(
        map['diskSizeGib'],
        pulumi.decodeString,
      ),
    );
  }
}
