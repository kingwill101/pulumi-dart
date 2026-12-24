// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of UpdateConfig
class const UpdateConfigResponse({
  /// The maximum number of nodes unavailable at once during a version update. Nodes will be updated in parallel. This value or maxUnavailablePercentage is required to have a value.The maximum number is 100.
  final pulumi.Input<int?>? maxUnavailable,

  /// The maximum percentage of nodes unavailable during a version update. This percentage of nodes will be updated in parallel, up to 100 nodes at once. This value or maxUnavailable is required to have a value.
  final pulumi.Input<int?>? maxUnavailablePercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnavailable': ?maxUnavailable,
      'maxUnavailablePercentage': ?maxUnavailablePercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        pulumi.decodeInt,
      ),
      maxUnavailablePercentage: pulumi.decodeOptionalInput(
        map['maxUnavailablePercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
