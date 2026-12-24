// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_pm_suspend_to_disk.dart';
import 'domain_pm_suspend_to_mem.dart';

class const DomainPm({
  /// Configures the suspend to disk feature for power management.
  final pulumi.Input<DomainPmSuspendToDisk?>? suspendToDisk,

  /// Configures the suspend to disk feature for power management.
  final pulumi.Input<DomainPmSuspendToMem?>? suspendToMem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'suspendToDisk':
          ?pulumi.Input.mapOptionalInputValue<
            DomainPmSuspendToDisk,
            Map<String, dynamic>
          >(suspendToDisk, (value) => value.toMap()),
      'suspendToMem':
          ?pulumi.Input.mapOptionalInputValue<
            DomainPmSuspendToMem,
            Map<String, dynamic>
          >(suspendToMem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      suspendToDisk: pulumi.decodeOptionalObjectInput(
        map['suspendToDisk'],
        DomainPmSuspendToDisk.fromMap,
      ),
      suspendToMem: pulumi.decodeOptionalObjectInput(
        map['suspendToMem'],
        DomainPmSuspendToMem.fromMap,
      ),
    );
  }
}
