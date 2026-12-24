// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_features_hyper_vavic.dart';
import 'domain_features_hyper_vemsr_bitmap.dart';
import 'domain_features_hyper_vevmcs.dart';
import 'domain_features_hyper_vfrequencies.dart';
import 'domain_features_hyper_vipi.dart';
import 'domain_features_hyper_vre_enlightenment.dart';
import 'domain_features_hyper_vrelaxed.dart';
import 'domain_features_hyper_vreset.dart';
import 'domain_features_hyper_vruntime.dart';
import 'domain_features_hyper_vspinlocks.dart';
import 'domain_features_hyper_vstimer.dart';
import 'domain_features_hyper_vsynic.dart';
import 'domain_features_hyper_vtlb_flush.dart';
import 'domain_features_hyper_vvapic.dart';
import 'domain_features_hyper_vvendor_id.dart';
import 'domain_features_hyper_vvp_index.dart';
import 'domain_features_hyper_vxmm_input.dart';

class const DomainFeaturesHyperV({
  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVAvic?>? avic,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVEmsrBitmap?>? emsrBitmap,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVEvmcs?>? evmcs,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVFrequencies?>? frequencies,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVIpi?>? ipi,

  /// Sets the mode of operation for Hyper-V features in the domain.
  final pulumi.Input<String?>? mode,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVReEnlightenment?>? reEnlightenment,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVRelaxed?>? relaxed,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVReset?>? reset,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVRuntime?>? runtime,

  /// Controls the spinlock feature settings for Hyper-V.
  final pulumi.Input<DomainFeaturesHyperVSpinlocks?>? spinlocks,

  /// Configures synthetic timer functionality for Hyper-V.
  final pulumi.Input<DomainFeaturesHyperVStimer?>? stimer,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVSynic?>? synic,

  /// Controls the Translation Lookaside Buffer (TLB) flush functionality for Hyper-V.
  final pulumi.Input<DomainFeaturesHyperVTlbFlush?>? tlbFlush,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVVapic?>? vapic,

  /// Configures the vendor ID presented to the guest operating system by Hyper-V.
  final pulumi.Input<DomainFeaturesHyperVVendorId?>? vendorId,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVVpIndex?>? vpIndex,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHyperVXmmInput?>? xmmInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avic':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVAvic,
            Map<String, dynamic>
          >(avic, (value) => value.toMap()),
      'emsrBitmap':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVEmsrBitmap,
            Map<String, dynamic>
          >(emsrBitmap, (value) => value.toMap()),
      'evmcs':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVEvmcs,
            Map<String, dynamic>
          >(evmcs, (value) => value.toMap()),
      'frequencies':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVFrequencies,
            Map<String, dynamic>
          >(frequencies, (value) => value.toMap()),
      'ipi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVIpi,
            Map<String, dynamic>
          >(ipi, (value) => value.toMap()),
      'mode': ?mode,
      'reEnlightenment':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVReEnlightenment,
            Map<String, dynamic>
          >(reEnlightenment, (value) => value.toMap()),
      'relaxed':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVRelaxed,
            Map<String, dynamic>
          >(relaxed, (value) => value.toMap()),
      'reset':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVReset,
            Map<String, dynamic>
          >(reset, (value) => value.toMap()),
      'runtime':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVRuntime,
            Map<String, dynamic>
          >(runtime, (value) => value.toMap()),
      'spinlocks':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVSpinlocks,
            Map<String, dynamic>
          >(spinlocks, (value) => value.toMap()),
      'stimer':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVStimer,
            Map<String, dynamic>
          >(stimer, (value) => value.toMap()),
      'synic':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVSynic,
            Map<String, dynamic>
          >(synic, (value) => value.toMap()),
      'tlbFlush':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVTlbFlush,
            Map<String, dynamic>
          >(tlbFlush, (value) => value.toMap()),
      'vapic':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVVapic,
            Map<String, dynamic>
          >(vapic, (value) => value.toMap()),
      'vendorId':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVVendorId,
            Map<String, dynamic>
          >(vendorId, (value) => value.toMap()),
      'vpIndex':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVVpIndex,
            Map<String, dynamic>
          >(vpIndex, (value) => value.toMap()),
      'xmmInput':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperVXmmInput,
            Map<String, dynamic>
          >(xmmInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avic: pulumi.decodeOptionalObjectInput(
        map['avic'],
        DomainFeaturesHyperVAvic.fromMap,
      ),
      emsrBitmap: pulumi.decodeOptionalObjectInput(
        map['emsrBitmap'],
        DomainFeaturesHyperVEmsrBitmap.fromMap,
      ),
      evmcs: pulumi.decodeOptionalObjectInput(
        map['evmcs'],
        DomainFeaturesHyperVEvmcs.fromMap,
      ),
      frequencies: pulumi.decodeOptionalObjectInput(
        map['frequencies'],
        DomainFeaturesHyperVFrequencies.fromMap,
      ),
      ipi: pulumi.decodeOptionalObjectInput(
        map['ipi'],
        DomainFeaturesHyperVIpi.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      reEnlightenment: pulumi.decodeOptionalObjectInput(
        map['reEnlightenment'],
        DomainFeaturesHyperVReEnlightenment.fromMap,
      ),
      relaxed: pulumi.decodeOptionalObjectInput(
        map['relaxed'],
        DomainFeaturesHyperVRelaxed.fromMap,
      ),
      reset: pulumi.decodeOptionalObjectInput(
        map['reset'],
        DomainFeaturesHyperVReset.fromMap,
      ),
      runtime: pulumi.decodeOptionalObjectInput(
        map['runtime'],
        DomainFeaturesHyperVRuntime.fromMap,
      ),
      spinlocks: pulumi.decodeOptionalObjectInput(
        map['spinlocks'],
        DomainFeaturesHyperVSpinlocks.fromMap,
      ),
      stimer: pulumi.decodeOptionalObjectInput(
        map['stimer'],
        DomainFeaturesHyperVStimer.fromMap,
      ),
      synic: pulumi.decodeOptionalObjectInput(
        map['synic'],
        DomainFeaturesHyperVSynic.fromMap,
      ),
      tlbFlush: pulumi.decodeOptionalObjectInput(
        map['tlbFlush'],
        DomainFeaturesHyperVTlbFlush.fromMap,
      ),
      vapic: pulumi.decodeOptionalObjectInput(
        map['vapic'],
        DomainFeaturesHyperVVapic.fromMap,
      ),
      vendorId: pulumi.decodeOptionalObjectInput(
        map['vendorId'],
        DomainFeaturesHyperVVendorId.fromMap,
      ),
      vpIndex: pulumi.decodeOptionalObjectInput(
        map['vpIndex'],
        DomainFeaturesHyperVVpIndex.fromMap,
      ),
      xmmInput: pulumi.decodeOptionalObjectInput(
        map['xmmInput'],
        DomainFeaturesHyperVXmmInput.fromMap,
      ),
    );
  }
}
