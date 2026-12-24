// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of PointInTimeRecoverySpecification
class const PointInTimeRecoverySpecificationResponse({
  /// Indicates whether point in time recovery is enabled (true) or disabled (false) on the table.
  final pulumi.Input<bool?>? pointInTimeRecoveryEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pointInTimeRecoveryEnabled': ?pointInTimeRecoveryEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pointInTimeRecoveryEnabled: pulumi.decodeOptionalInput(
        map['pointInTimeRecoveryEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
