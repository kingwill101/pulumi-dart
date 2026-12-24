// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionalHostnamesResult({
  /// When the regional hostname was created
  required final pulumi.Input<String> createdOn,

  /// DNS hostname to be regionalized, must be a subdomain of the zone. Wildcards are supported for one level, e.g `*.example.com`
  required final pulumi.Input<String> hostname,

  /// DNS hostname to be regionalized, must be a subdomain of the zone. Wildcards are supported for one level, e.g `*.example.com`
  required final pulumi.Input<String> id,

  /// Identifying key for the region
  required final pulumi.Input<String> regionKey,

  /// Configure which routing method to use for the regional hostname
  required final pulumi.Input<String> routing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'hostname': hostname,
      'id': id,
      'regionKey': regionKey,
      'routing': routing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      regionKey: pulumi.decodeInput(map['regionKey'], pulumi.decodeString),
      routing: pulumi.decodeInput(map['routing'], pulumi.decodeString),
    );
  }
}
