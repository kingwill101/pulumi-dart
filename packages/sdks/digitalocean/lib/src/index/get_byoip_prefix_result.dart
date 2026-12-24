// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getByoipPrefix.
class const GetByoipPrefixResult({
  /// A boolean indicating whether the prefix is currently being advertised.
  final bool? advertised,

  /// The reason for failure if the status is "failed".
  final String? failureReason,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The CIDR notation of the prefix (e.g., "192.0.2.0/24").
  final String? prefix,

  /// The DigitalOcean region where the prefix is deployed.
  final String? region,

  /// The current status of the BYOIP prefix (e.g., "verified", "pending", "failed").
  final String? status,

  /// The UUID of the BYOIP prefix.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertised': ?advertised,
      'failureReason': ?failureReason,
      'id': ?id,
      'prefix': ?prefix,
      'region': ?region,
      'status': ?status,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertised: pulumi.decodeOptional(map['advertised'], pulumi.decodeBool),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
