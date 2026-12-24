// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_features_hyper_vstimer_direct.dart';

class const DomainFeaturesHyperVStimer({
  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVStimerDirect?>? direct,

  /// Sets the PS2 feature state; valid values are usually "on" or "off" to enable or disable the PS/2-related feature for the domain.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#hypervisor-features&gt;
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direct':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVStimerDirect,
            Map<String, dynamic>
          >(direct, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direct: pulumi.decodeOptionalObjectInput(
        map['direct'],
        DomainFeaturesHyperVStimerDirect.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
