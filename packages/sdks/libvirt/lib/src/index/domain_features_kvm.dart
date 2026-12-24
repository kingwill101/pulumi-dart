// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_features_kvm_dirty_ring.dart';
import 'domain_features_kvm_hidden.dart';
import 'domain_features_kvm_hint_dedicated.dart';
import 'domain_features_kvm_poll_control.dart';
import 'domain_features_kvm_pvipi.dart';

class const DomainFeaturesKvm({
  /// Configures the dirty ring feature for KVM, which optimizes memory management during virtual machine execution.
  final pulumi.Input<DomainFeaturesKvmDirtyRing?>? dirtyRing,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesKvmHidden?>? hidden,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesKvmHintDedicated?>? hintDedicated,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesKvmPollControl?>? pollControl,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesKvmPvipi?>? pvipi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dirtyRing':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesKvmDirtyRing,
            Map<String, dynamic>
          >(dirtyRing, (value) => value.toMap()),
      'hidden':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesKvmHidden,
            Map<String, dynamic>
          >(hidden, (value) => value.toMap()),
      'hintDedicated':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesKvmHintDedicated,
            Map<String, dynamic>
          >(hintDedicated, (value) => value.toMap()),
      'pollControl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesKvmPollControl,
            Map<String, dynamic>
          >(pollControl, (value) => value.toMap()),
      'pvipi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesKvmPvipi,
            Map<String, dynamic>
          >(pvipi, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dirtyRing: pulumi.decodeOptionalObjectInput(
        map['dirtyRing'],
        DomainFeaturesKvmDirtyRing.fromMap,
      ),
      hidden: pulumi.decodeOptionalObjectInput(
        map['hidden'],
        DomainFeaturesKvmHidden.fromMap,
      ),
      hintDedicated: pulumi.decodeOptionalObjectInput(
        map['hintDedicated'],
        DomainFeaturesKvmHintDedicated.fromMap,
      ),
      pollControl: pulumi.decodeOptionalObjectInput(
        map['pollControl'],
        DomainFeaturesKvmPollControl.fromMap,
      ),
      pvipi: pulumi.decodeOptionalObjectInput(
        map['pvipi'],
        DomainFeaturesKvmPvipi.fromMap,
      ),
    );
  }
}
