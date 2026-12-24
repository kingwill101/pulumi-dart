// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_reserved_ip_get_reserved_ip_args_doc}
/// Arguments for getReservedIp.
/// {@endtemplate}
/// {@macro pulumi_index_get_reserved_ip_get_reserved_ip_args_doc}
class const GetReservedIpArgs({
  /// The allocated IP address of the specific reserved IP to retrieve.
  required final pulumi.Input<String> ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
    );
  }
}
