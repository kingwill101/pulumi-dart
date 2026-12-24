// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_regional_hostname_regional_hostname_args_doc}
/// The set of arguments for RegionalHostname.
/// {@endtemplate}
/// {@macro pulumi_index_regional_hostname_regional_hostname_args_doc}
class const RegionalHostnameArgs({
  /// DNS hostname to be regionalized, must be a subdomain of the zone. Wildcards are supported for one level, e.g `*.example.com`
  required final pulumi.Input<String> hostname,

  /// Identifying key for the region
  required final pulumi.Input<String> regionKey,

  /// Configure which routing method to use for the regional hostname
  final pulumi.Input<String?>? routing,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'regionKey': regionKey,
      'routing': ?routing,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      regionKey: pulumi.decodeInput(map['regionKey'], pulumi.decodeString),
      routing: pulumi.decodeOptionalInput(map['routing'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
