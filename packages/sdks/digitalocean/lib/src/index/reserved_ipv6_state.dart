// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReservedIpv6 resources.
class const ReservedIpv6State({
  final pulumi.Input<int?>? dropletId,
  final pulumi.Input<String?>? ip,

  /// The region that the reserved IPv6 needs to be reserved to.
  final pulumi.Input<String?>? regionSlug,

  /// the uniform resource name for the reserved ipv6
  final pulumi.Input<String?>? reservedIpv6Urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'ip': ?ip,
      'regionSlug': ?regionSlug,
      'reservedIpv6Urn': ?reservedIpv6Urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      regionSlug: pulumi.decodeOptionalInput(
        map['regionSlug'],
        pulumi.decodeString,
      ),
      reservedIpv6Urn: pulumi.decodeOptionalInput(
        map['reservedIpv6Urn'],
        pulumi.decodeString,
      ),
    );
  }
}
