// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ip_ranges_get_ip_ranges_args_doc}
/// Arguments for getIpRanges.
/// {@endtemplate}
/// {@macro pulumi_index_get_ip_ranges_get_ip_ranges_args_doc}
class const GetIpRangesArgs({
  /// Specified as `jdcloud` to list IPs used by JD Cloud data centers.
  final pulumi.Input<String?>? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networks': ?networks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        pulumi.decodeString,
      ),
    );
  }
}
