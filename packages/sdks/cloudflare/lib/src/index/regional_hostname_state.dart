// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegionalHostname resources.
class const RegionalHostnameState({
  /// When the regional hostname was created
  final pulumi.Input<String?>? createdOn,

  /// DNS hostname to be regionalized, must be a subdomain of the zone. Wildcards are supported for one level, e.g `*.example.com`
  final pulumi.Input<String?>? hostname,

  /// Identifying key for the region
  final pulumi.Input<String?>? regionKey,

  /// Configure which routing method to use for the regional hostname
  final pulumi.Input<String?>? routing,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'hostname': ?hostname,
      'regionKey': ?regionKey,
      'routing': ?routing,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      regionKey: pulumi.decodeOptionalInput(
        map['regionKey'],
        pulumi.decodeString,
      ),
      routing: pulumi.decodeOptionalInput(map['routing'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
