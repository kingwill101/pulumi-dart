// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesHyperVSpinlocks({
  /// Configures the number of retries for spinlocks in Hyper-V.
  final pulumi.Input<double?>? retries,

  /// Sets the PS2 feature state; valid values are usually "on" or "off" to enable or disable the PS/2-related feature for the domain.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#hypervisor-features&gt;
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retries': ?retries, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeNumber),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
