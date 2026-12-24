// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_reserved_ipv6_reserved_ipv6_args_doc}
/// The set of arguments for ReservedIpv6.
/// {@endtemplate}
/// {@macro pulumi_index_reserved_ipv6_reserved_ipv6_args_doc}
class const ReservedIpv6Args({
  final pulumi.Input<int?>? dropletId,
  final pulumi.Input<String?>? ip,

  /// The region that the reserved IPv6 needs to be reserved to.
  required final pulumi.Input<String> regionSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'ip': ?ip,
      'regionSlug': regionSlug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      regionSlug: pulumi.decodeInput(map['regionSlug'], pulumi.decodeString),
    );
  }
}
