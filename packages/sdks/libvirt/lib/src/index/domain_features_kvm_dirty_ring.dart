// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesKvmDirtyRing({
  /// Sets the size of the dirty ring buffer for KVM, which affects the efficiency of memory updates.
  final pulumi.Input<double?>? size,

  /// Sets the PS2 feature state; valid values are usually "on" or "off" to enable or disable the PS/2-related feature for the domain.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#hypervisor-features&gt;
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
