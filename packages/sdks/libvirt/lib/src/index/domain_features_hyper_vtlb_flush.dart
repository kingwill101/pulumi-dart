// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_features_hyper_vtlb_flush_direct.dart';
import 'domain_features_hyper_vtlb_flush_extended.dart';

class const DomainFeaturesHyperVTlbFlush({
  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVTlbFlushDirect?>? direct,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVTlbFlushExtended?>? extended,

  /// Sets the PS2 feature state; valid values are usually "on" or "off" to enable or disable the PS/2-related feature for the domain.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#hypervisor-features&gt;
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direct':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVTlbFlushDirect,
            Map<String, dynamic>
          >(direct, (value) => value.toMap()),
      'extended':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVTlbFlushExtended,
            Map<String, dynamic>
          >(extended, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direct: pulumi.decodeOptionalObjectInput(
        map['direct'],
        DomainFeaturesHyperVTlbFlushDirect.fromMap,
      ),
      extended: pulumi.decodeOptionalObjectInput(
        map['extended'],
        DomainFeaturesHyperVTlbFlushExtended.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
