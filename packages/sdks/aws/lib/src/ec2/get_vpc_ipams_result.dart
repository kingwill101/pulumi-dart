// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipams_filter.dart';
import 'get_vpc_ipams_ipam.dart';

/// Result data returned by getVpcIpams.
class const GetVpcIpamsResult({
  final List<GetVpcIpamsFilter>? filters,
  final List<String>? ipamIds,

  /// List of IPAM resources matching the provided arguments.
  final List<GetVpcIpamsIpam>? ipams,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcIpamsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ipamIds': ?ipamIds,
      'ipams': ?switch (ipams) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcIpamsIpam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcIpamsFilter.fromMap),
      ),
      ipamIds: pulumi.decodeOptional(
        map['ipamIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipams: pulumi.decodeOptional(
        map['ipams'],
        (value) => pulumi.decodeObjectList(value, GetVpcIpamsIpam.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
