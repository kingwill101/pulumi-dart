// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_performance_config_fixed_iops.dart';
import 'instance_performance_config_iops_per_tb.dart';

class const InstancePerformanceConfig({
  /// The instance will have a fixed provisioned IOPS value,
  /// which will remain constant regardless of instance
  /// capacity.
  /// Structure is documented below.
  final pulumi.Input<InstancePerformanceConfigFixedIops?>? fixedIops,

  /// The instance provisioned IOPS will change dynamically
  /// based on the capacity of the instance.
  /// Structure is documented below.
  final pulumi.Input<InstancePerformanceConfigIopsPerTb?>? iopsPerTb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedIops':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePerformanceConfigFixedIops,
            Map<String, dynamic>
          >(fixedIops, (value) => value.toMap()),
      'iopsPerTb':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePerformanceConfigIopsPerTb,
            Map<String, dynamic>
          >(iopsPerTb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedIops: pulumi.decodeOptionalObjectInput(
        map['fixedIops'],
        InstancePerformanceConfigFixedIops.fromMap,
      ),
      iopsPerTb: pulumi.decodeOptionalObjectInput(
        map['iopsPerTb'],
        InstancePerformanceConfigIopsPerTb.fromMap,
      ),
    );
  }
}
