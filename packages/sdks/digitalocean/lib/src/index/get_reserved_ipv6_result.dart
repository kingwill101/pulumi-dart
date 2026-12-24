// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReservedIpv6.
class const GetReservedIpv6Result({
  /// The Droplet id that the reserved IP has been assigned to.
  final int? dropletId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ip,

  /// The region that the reserved IPv6 is reserved to.
  final String? regionSlug,

  /// The uniform resource name of the reserved IPv6.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'id': ?id,
      'ip': ?ip,
      'regionSlug': ?regionSlug,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptional(map['dropletId'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      regionSlug: pulumi.decodeOptional(map['regionSlug'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
