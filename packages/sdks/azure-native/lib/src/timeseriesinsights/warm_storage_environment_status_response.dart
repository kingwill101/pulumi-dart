// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An object that represents the status of warm storage on an environment.
class const WarmStorageEnvironmentStatusResponse({
  /// A value that represents the number of properties used by the environment for S1/S2 SKU and number of properties used by Warm Store for PAYG SKU
  final pulumi.Input<int?>? currentCount,

  /// A value that represents the maximum number of properties used allowed by the environment for S1/S2 SKU and maximum number of properties allowed by Warm Store for PAYG SKU.
  final pulumi.Input<int?>? maxCount,

  /// This string represents the state of warm storage properties usage. It can be "Ok", "Error", "Unknown".
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentCount': ?currentCount,
      'maxCount': ?maxCount,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentCount: pulumi.decodeOptionalInput(
        map['currentCount'],
        pulumi.decodeInt,
      ),
      maxCount: pulumi.decodeOptionalInput(map['maxCount'], pulumi.decodeInt),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
