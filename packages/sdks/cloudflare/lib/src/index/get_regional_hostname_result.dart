// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionalHostname.
class const GetRegionalHostnameResult({
  /// When the regional hostname was created
  final String? createdOn,

  /// DNS hostname to be regionalized, must be a subdomain of the zone. Wildcards are supported for one level, e.g `*.example.com`
  final String? hostname,

  /// DNS hostname to be regionalized, must be a subdomain of the zone. Wildcards are supported for one level, e.g `*.example.com`
  final String? id,

  /// Identifying key for the region
  final String? regionKey,

  /// Configure which routing method to use for the regional hostname
  final String? routing,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'hostname': ?hostname,
      'id': ?id,
      'regionKey': ?regionKey,
      'routing': ?routing,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      regionKey: pulumi.decodeOptional(map['regionKey'], pulumi.decodeString),
      routing: pulumi.decodeOptional(map['routing'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
