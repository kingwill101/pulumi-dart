// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The failover policy for a given region of a database account.
class const FailoverPolicyResponse({
  /// The failover priority of the region. A failover priority of 0 indicates a write region. The maximum value for a failover priority = (total number of regions - 1). Failover priority values must be unique for each of the regions in which the database account exists.
  final pulumi.Input<int?>? failoverPriority,

  /// The unique identifier of the region in which the database account replicates to. Example: &lt;accountName&gt;-&lt;locationName&gt;.
  required final pulumi.Input<String> id,

  /// The name of the region in which the database account exists.
  final pulumi.Input<String?>? locationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverPriority': ?failoverPriority,
      'id': id,
      'locationName': ?locationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverPriority: pulumi.decodeOptionalInput(
        map['failoverPriority'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      locationName: pulumi.decodeOptionalInput(
        map['locationName'],
        pulumi.decodeString,
      ),
    );
  }
}
