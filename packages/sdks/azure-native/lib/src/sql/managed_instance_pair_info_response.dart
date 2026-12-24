// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pairs of Managed Instances in the failover group.
class const ManagedInstancePairInfoResponse({
  /// Id of Partner Managed Instance in pair.
  final pulumi.Input<String?>? partnerManagedInstanceId,

  /// Id of Primary Managed Instance in pair.
  final pulumi.Input<String?>? primaryManagedInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerManagedInstanceId': ?partnerManagedInstanceId,
      'primaryManagedInstanceId': ?primaryManagedInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerManagedInstanceId: pulumi.decodeOptionalInput(
        map['partnerManagedInstanceId'],
        pulumi.decodeString,
      ),
      primaryManagedInstanceId: pulumi.decodeOptionalInput(
        map['primaryManagedInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
