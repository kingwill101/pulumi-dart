// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerInstanceLifecyclePolicyMetadataBasedReadinessSignal({
  /// The number of seconds to wait for a readiness signal during initialization before timing out.
  final pulumi.Input<int?>? timeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timeoutSec': ?timeoutSec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeoutSec: pulumi.decodeOptionalInput(
        map['timeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
