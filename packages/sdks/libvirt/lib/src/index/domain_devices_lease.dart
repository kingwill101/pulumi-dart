// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_lease_target.dart';

class const DomainDevicesLease({
  /// Defines a unique key for identifying the lease within the domain configuration.
  required final pulumi.Input<String> key,

  /// Configures the lockspace for the lease, ensuring exclusive access to the leased device.
  required final pulumi.Input<String> lockspace,

  /// Specifies the target configuration for the lease, defining where the lease applies.
  final pulumi.Input<DomainDevicesLeaseTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'lockspace': lockspace,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesLeaseTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      lockspace: pulumi.decodeInput(map['lockspace'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesLeaseTarget.fromMap,
      ),
    );
  }
}
