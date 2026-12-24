// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_reserved_ip_reserved_ip_args_doc}
/// The set of arguments for ReservedIp.
/// {@endtemplate}
/// {@macro pulumi_index_reserved_ip_reserved_ip_args_doc}
class const ReservedIpArgs({
  /// The ID of Droplet that the reserved IP will be assigned to.
  final pulumi.Input<int?>? dropletId,

  /// The IP Address of the resource
  final pulumi.Input<String?>? ipAddress,

  /// The region that the reserved IP is reserved to.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'ipAddress': ?ipAddress,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
