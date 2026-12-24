// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInferencePoolStatus.
class GetInferencePoolStatusResult {
  /// Gets or sets the actual number of instances in the pool.
  final int? actualCapacity;

  /// Gets or sets the actual number of groups in the pool.
  final int? groupCount;

  /// Gets or sets the requested number of instances for the pool.
  final int? requestedCapacity;

  /// Gets or sets the number of instances in the pool reserved by the system.
  final int? reservedCapacity;

  /// Creates a new [GetInferencePoolStatusResult].
  /// [actualCapacity] Gets or sets the actual number of instances in the pool.
  /// [groupCount] Gets or sets the actual number of groups in the pool.
  /// [requestedCapacity] Gets or sets the requested number of instances for the pool.
  /// [reservedCapacity] Gets or sets the number of instances in the pool reserved by the system.
  new({
    int? actualCapacity,
    int? groupCount,
    int? requestedCapacity,
    int? reservedCapacity,
  }) : actualCapacity = actualCapacity ?? 0,
       groupCount = groupCount ?? 0,
       requestedCapacity = requestedCapacity ?? 0,
       reservedCapacity = reservedCapacity ?? 0;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualCapacity': ?actualCapacity,
      'groupCount': ?groupCount,
      'requestedCapacity': ?requestedCapacity,
      'reservedCapacity': ?reservedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualCapacity: pulumi.decodeOptional(
        map['actualCapacity'],
        pulumi.decodeInt,
      ),
      groupCount: pulumi.decodeOptional(map['groupCount'], pulumi.decodeInt),
      requestedCapacity: pulumi.decodeOptional(
        map['requestedCapacity'],
        pulumi.decodeInt,
      ),
      reservedCapacity: pulumi.decodeOptional(
        map['reservedCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
