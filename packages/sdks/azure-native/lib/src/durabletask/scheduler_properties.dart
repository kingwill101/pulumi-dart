// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduler_sku.dart';

/// Details of the Scheduler
class const SchedulerProperties({
  /// IP allow list for durable task scheduler. Values can be IPv4, IPv6 or CIDR
  required final pulumi.Input<List<String>> ipAllowlist,

  /// Allow or disallow public network access to durable task scheduler
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// SKU of the durable task scheduler
  required final pulumi.Input<SchedulerSku> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAllowlist': ipAllowlist,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sku': pulumi.Input.mapInputValue<SchedulerSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAllowlist: pulumi.decodeInput(
        map['ipAllowlist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], SchedulerSku.fromMap),
    );
  }
}
