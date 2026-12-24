// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_features_aia.dart';
import 'domain_features_apic.dart';
import 'domain_features_async_teardown.dart';
import 'domain_features_capabilities.dart';
import 'domain_features_ccf_assist.dart';
import 'domain_features_cfpc.dart';
import 'domain_features_gic.dart';
import 'domain_features_hap.dart';
import 'domain_features_hpt.dart';
import 'domain_features_htm.dart';
import 'domain_features_hyper_v.dart';
import 'domain_features_ibs.dart';
import 'domain_features_ioapic.dart';
import 'domain_features_kvm.dart';
import 'domain_features_msrs.dart';
import 'domain_features_nested_hv.dart';
import 'domain_features_pmu.dart';
import 'domain_features_ps2.dart';
import 'domain_features_pv_spinlock.dart';
import 'domain_features_ras.dart';
import 'domain_features_sbbc.dart';
import 'domain_features_smm.dart';
import 'domain_features_tcg.dart';
import 'domain_features_vm_core_info.dart';
import 'domain_features_vm_port.dart';
import 'domain_features_xen.dart';

class const DomainFeatures({
  /// Controls ACPI support for the domain, allowing for power management and sleep states within the guest OS.
  final pulumi.Input<bool?>? acpi,

  /// Enables or disables AIA (Advanced Interrupt Affinity) support for the domain, which optimizes interrupt handling.
  final pulumi.Input<DomainFeaturesAia?>? aia,

  /// Configures APIC (Advanced Programmable Interrupt Controller) support for the domain, which is essential for handling interrupts.
  final pulumi.Input<DomainFeaturesApic?>? apic,

  /// Configures asynchronous teardown behavior for the domain, enhancing performance during shutdown processes.
  final pulumi.Input<DomainFeaturesAsyncTeardown?>? asyncTeardown,

  /// Defines the set of capabilities that can be enabled for the domain, influencing its operational features and constraints.
  final pulumi.Input<DomainFeaturesCapabilities?>? capabilities,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesCcfAssist?>? ccfAssist,

  /// Configures whether the domain supports CFPC features.
  final pulumi.Input<DomainFeaturesCfpc?>? cfpc,

  /// Configures whether the domain supports GIC (Generic Interrupt Controller) features.
  final pulumi.Input<DomainFeaturesGic?>? gic,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHap?>? hap,

  /// Configures whether the domain supports Hardware Paging Translation (HPT).
  final pulumi.Input<DomainFeaturesHpt?>? hpt,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesHtm?>? htm,

  /// Configures the availability of Hyper-V specific features for the domain.
  final pulumi.Input<DomainFeaturesHyperV?>? hyperV,

  /// Configures the Instruction Based Sampling feature for the domain.
  final pulumi.Input<DomainFeaturesIbs?>? ibs,

  /// Controls the configuration of the I/O APIC feature in the domain.
  final pulumi.Input<DomainFeaturesIoapic?>? ioapic,

  /// Configures the availability of KVM specific features for the domain.
  final pulumi.Input<DomainFeaturesKvm?>? kvm,

  /// Controls the management of Model Specific Registers (MSRs) for the guest, allowing for low-level CPU features.
  final pulumi.Input<DomainFeaturesMsrs?>? msrs,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesNestedHv?>? nestedHv,

  /// Enables PAE (Physical Address Extension) feature, allowing the guest to support more than 4GB of RAM.
  final pulumi.Input<bool?>? pae,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesPmu?>? pmu,

  /// Configures the private network feature, allowing for isolated network configurations within the guest.
  final pulumi.Input<bool?>? privNet,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesPs2?>? ps2,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesPvSpinlock?>? pvSpinlock,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesRas?>? ras,

  /// Configures Shared Bandwidth Bridge Capability (SBBC) to optimize bandwidth sharing among VMs.
  final pulumi.Input<DomainFeaturesSbbc?>? sbbc,

  /// Enables Secure Memory Management (SMM), providing additional security features for the guest.
  final pulumi.Input<DomainFeaturesSmm?>? smm,

  /// Enables Trusted Computing Group (TCG) features for secure computing environments.
  final pulumi.Input<DomainFeaturesTcg?>? tcg,

  /// Enables Viridian features for enhanced virtualization capabilities on Windows guests.
  final pulumi.Input<bool?>? viridian,
  final pulumi.Input<bool?>? virtualization,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesVmCoreInfo?>? vmCoreInfo,

  /// Enables or disables support for PS/2 devices in the virtual machine.
  final pulumi.Input<DomainFeaturesVmPort?>? vmPort,

  /// Enables or disables features specific to Xen virtualization, controlling various aspects of guest management.
  final pulumi.Input<DomainFeaturesXen?>? xen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi': ?acpi,
      'aia':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesAia,
            Map<String, dynamic>
          >(aia, (value) => value.toMap()),
      'apic':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesApic,
            Map<String, dynamic>
          >(apic, (value) => value.toMap()),
      'asyncTeardown':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesAsyncTeardown,
            Map<String, dynamic>
          >(asyncTeardown, (value) => value.toMap()),
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesCapabilities,
            Map<String, dynamic>
          >(capabilities, (value) => value.toMap()),
      'ccfAssist':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesCcfAssist,
            Map<String, dynamic>
          >(ccfAssist, (value) => value.toMap()),
      'cfpc':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesCfpc,
            Map<String, dynamic>
          >(cfpc, (value) => value.toMap()),
      'gic':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesGic,
            Map<String, dynamic>
          >(gic, (value) => value.toMap()),
      'hap':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHap,
            Map<String, dynamic>
          >(hap, (value) => value.toMap()),
      'hpt':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHpt,
            Map<String, dynamic>
          >(hpt, (value) => value.toMap()),
      'htm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHtm,
            Map<String, dynamic>
          >(htm, (value) => value.toMap()),
      'hyperV':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesHyperV,
            Map<String, dynamic>
          >(hyperV, (value) => value.toMap()),
      'ibs':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesIbs,
            Map<String, dynamic>
          >(ibs, (value) => value.toMap()),
      'ioapic':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesIoapic,
            Map<String, dynamic>
          >(ioapic, (value) => value.toMap()),
      'kvm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesKvm,
            Map<String, dynamic>
          >(kvm, (value) => value.toMap()),
      'msrs':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesMsrs,
            Map<String, dynamic>
          >(msrs, (value) => value.toMap()),
      'nestedHv':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesNestedHv,
            Map<String, dynamic>
          >(nestedHv, (value) => value.toMap()),
      'pae': ?pae,
      'pmu':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesPmu,
            Map<String, dynamic>
          >(pmu, (value) => value.toMap()),
      'privNet': ?privNet,
      'ps2':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesPs2,
            Map<String, dynamic>
          >(ps2, (value) => value.toMap()),
      'pvSpinlock':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesPvSpinlock,
            Map<String, dynamic>
          >(pvSpinlock, (value) => value.toMap()),
      'ras':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesRas,
            Map<String, dynamic>
          >(ras, (value) => value.toMap()),
      'sbbc':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesSbbc,
            Map<String, dynamic>
          >(sbbc, (value) => value.toMap()),
      'smm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesSmm,
            Map<String, dynamic>
          >(smm, (value) => value.toMap()),
      'tcg':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesTcg,
            Map<String, dynamic>
          >(tcg, (value) => value.toMap()),
      'viridian': ?viridian,
      'virtualization': ?virtualization,
      'vmCoreInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesVmCoreInfo,
            Map<String, dynamic>
          >(vmCoreInfo, (value) => value.toMap()),
      'vmPort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesVmPort,
            Map<String, dynamic>
          >(vmPort, (value) => value.toMap()),
      'xen':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesXen,
            Map<String, dynamic>
          >(xen, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalInput(map['acpi'], pulumi.decodeBool),
      aia: pulumi.decodeOptionalObjectInput(
        map['aia'],
        DomainFeaturesAia.fromMap,
      ),
      apic: pulumi.decodeOptionalObjectInput(
        map['apic'],
        DomainFeaturesApic.fromMap,
      ),
      asyncTeardown: pulumi.decodeOptionalObjectInput(
        map['asyncTeardown'],
        DomainFeaturesAsyncTeardown.fromMap,
      ),
      capabilities: pulumi.decodeOptionalObjectInput(
        map['capabilities'],
        DomainFeaturesCapabilities.fromMap,
      ),
      ccfAssist: pulumi.decodeOptionalObjectInput(
        map['ccfAssist'],
        DomainFeaturesCcfAssist.fromMap,
      ),
      cfpc: pulumi.decodeOptionalObjectInput(
        map['cfpc'],
        DomainFeaturesCfpc.fromMap,
      ),
      gic: pulumi.decodeOptionalObjectInput(
        map['gic'],
        DomainFeaturesGic.fromMap,
      ),
      hap: pulumi.decodeOptionalObjectInput(
        map['hap'],
        DomainFeaturesHap.fromMap,
      ),
      hpt: pulumi.decodeOptionalObjectInput(
        map['hpt'],
        DomainFeaturesHpt.fromMap,
      ),
      htm: pulumi.decodeOptionalObjectInput(
        map['htm'],
        DomainFeaturesHtm.fromMap,
      ),
      hyperV: pulumi.decodeOptionalObjectInput(
        map['hyperV'],
        DomainFeaturesHyperV.fromMap,
      ),
      ibs: pulumi.decodeOptionalObjectInput(
        map['ibs'],
        DomainFeaturesIbs.fromMap,
      ),
      ioapic: pulumi.decodeOptionalObjectInput(
        map['ioapic'],
        DomainFeaturesIoapic.fromMap,
      ),
      kvm: pulumi.decodeOptionalObjectInput(
        map['kvm'],
        DomainFeaturesKvm.fromMap,
      ),
      msrs: pulumi.decodeOptionalObjectInput(
        map['msrs'],
        DomainFeaturesMsrs.fromMap,
      ),
      nestedHv: pulumi.decodeOptionalObjectInput(
        map['nestedHv'],
        DomainFeaturesNestedHv.fromMap,
      ),
      pae: pulumi.decodeOptionalInput(map['pae'], pulumi.decodeBool),
      pmu: pulumi.decodeOptionalObjectInput(
        map['pmu'],
        DomainFeaturesPmu.fromMap,
      ),
      privNet: pulumi.decodeOptionalInput(map['privNet'], pulumi.decodeBool),
      ps2: pulumi.decodeOptionalObjectInput(
        map['ps2'],
        DomainFeaturesPs2.fromMap,
      ),
      pvSpinlock: pulumi.decodeOptionalObjectInput(
        map['pvSpinlock'],
        DomainFeaturesPvSpinlock.fromMap,
      ),
      ras: pulumi.decodeOptionalObjectInput(
        map['ras'],
        DomainFeaturesRas.fromMap,
      ),
      sbbc: pulumi.decodeOptionalObjectInput(
        map['sbbc'],
        DomainFeaturesSbbc.fromMap,
      ),
      smm: pulumi.decodeOptionalObjectInput(
        map['smm'],
        DomainFeaturesSmm.fromMap,
      ),
      tcg: pulumi.decodeOptionalObjectInput(
        map['tcg'],
        DomainFeaturesTcg.fromMap,
      ),
      viridian: pulumi.decodeOptionalInput(map['viridian'], pulumi.decodeBool),
      virtualization: pulumi.decodeOptionalInput(
        map['virtualization'],
        pulumi.decodeBool,
      ),
      vmCoreInfo: pulumi.decodeOptionalObjectInput(
        map['vmCoreInfo'],
        DomainFeaturesVmCoreInfo.fromMap,
      ),
      vmPort: pulumi.decodeOptionalObjectInput(
        map['vmPort'],
        DomainFeaturesVmPort.fromMap,
      ),
      xen: pulumi.decodeOptionalObjectInput(
        map['xen'],
        DomainFeaturesXen.fromMap,
      ),
    );
  }
}
