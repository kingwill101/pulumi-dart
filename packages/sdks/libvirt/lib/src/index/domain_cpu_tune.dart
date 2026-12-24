// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_tune_cache_tune.dart';
import 'domain_cpu_tune_emulator_pin.dart';
import 'domain_cpu_tune_emulator_sched.dart';
import 'domain_cpu_tune_energy_tune.dart';
import 'domain_cpu_tune_io_thread_pin.dart';
import 'domain_cpu_tune_io_thread_sched.dart';
import 'domain_cpu_tune_memory_tune.dart';
import 'domain_cpu_tune_vcpu_pin.dart';
import 'domain_cpu_tune_vcpu_sched.dart';

class const DomainCpuTune({
  /// Specifies tuning parameters for cache optimization associated with the domain's CPU.
  final pulumi.Input<List<DomainCpuTuneCacheTune>?>? cacheTunes,

  /// Specifies the time period for scheduling emulator activities, influencing CPU allocation for the emulator's tasks.
  final pulumi.Input<double?>? emulatorPeriod,

  /// Enables or disables the pinning of the emulator to specific CPUs, which can enhance performance by reducing context switching.
  final pulumi.Input<DomainCpuTuneEmulatorPin?>? emulatorPin,

  /// Defines the allowed CPU time for the emulator, which can help in managing the performance of virtual machines.
  final pulumi.Input<double?>? emulatorQuota,

  /// Configures the scheduling algorithm for the emulator, impacting how CPU resources are allocated during execution.
  final pulumi.Input<DomainCpuTuneEmulatorSched?>? emulatorSched,
  final pulumi.Input<List<DomainCpuTuneEnergyTune>?>? energyTunes,

  /// Configures the global scheduling period for all CPUs, influencing the overall allocation of CPU time across the system.
  final pulumi.Input<double?>? globalPeriod,

  /// Sets the total CPU time available across all virtual CPUs, which can regulate resource usage for the domain.
  final pulumi.Input<double?>? globalQuota,

  /// Defines the scheduling period for IO threads, controlling the timing and frequency of IO operations on virtual devices.
  final pulumi.Input<double?>? ioThreadPeriod,

  /// Enables pinning of IO threads to specific CPUs, improving the performance of virtual block devices by reducing overhead.
  final pulumi.Input<List<DomainCpuTuneIoThreadPin>?>? ioThreadPins,

  /// Sets the allowed CPU time for IO threads, controlling their resource consumption during operation.
  final pulumi.Input<double?>? ioThreadQuota,

  /// Configures the scheduling parameters for IO threads, determining how they interact with CPU resources over time.
  final pulumi.Input<List<DomainCpuTuneIoThreadSched>?>? ioThreadScheds,

  /// Enables memory tuning parameters that control how memory resources are allocated and managed for the domain.
  final pulumi.Input<List<DomainCpuTuneMemoryTune>?>? memoryTunes,

  /// Defines the scheduling period for the domain's CPUs, determining the frequency of CPU resource allocation.
  final pulumi.Input<double?>? period,

  /// Sets the maximum CPU time allocation for the domain, controlling how much CPU resource the domain can utilize.
  final pulumi.Input<double?>? quota,

  /// Configures the relative weight of CPU resources assigned to the domain, influencing its priority in CPU scheduling.
  final pulumi.Input<double?>? shares,

  /// Enables pinning configurations for virtual CPUs, enhancing performance by binding specific virtual CPUs to physical cores.
  final pulumi.Input<List<DomainCpuTuneVcpuPin>?>? vcpuPins,

  /// Configures the scheduling parameters for virtual CPUs, impacting how CPU resources are allocated during execution.
  final pulumi.Input<List<DomainCpuTuneVcpuSched>?>? vcpuScheds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheTunes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneCacheTune>,
            List<Map<String, dynamic>>
          >(
            cacheTunes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneCacheTune,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emulatorPeriod': ?emulatorPeriod,
      'emulatorPin':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuTuneEmulatorPin,
            Map<String, dynamic>
          >(emulatorPin, (value) => value.toMap()),
      'emulatorQuota': ?emulatorQuota,
      'emulatorSched':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuTuneEmulatorSched,
            Map<String, dynamic>
          >(emulatorSched, (value) => value.toMap()),
      'energyTunes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneEnergyTune>,
            List<Map<String, dynamic>>
          >(
            energyTunes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneEnergyTune,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalPeriod': ?globalPeriod,
      'globalQuota': ?globalQuota,
      'ioThreadPeriod': ?ioThreadPeriod,
      'ioThreadPins':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneIoThreadPin>,
            List<Map<String, dynamic>>
          >(
            ioThreadPins,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneIoThreadPin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ioThreadQuota': ?ioThreadQuota,
      'ioThreadScheds':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneIoThreadSched>,
            List<Map<String, dynamic>>
          >(
            ioThreadScheds,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneIoThreadSched,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryTunes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneMemoryTune>,
            List<Map<String, dynamic>>
          >(
            memoryTunes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneMemoryTune,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'period': ?period,
      'quota': ?quota,
      'shares': ?shares,
      'vcpuPins':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneVcpuPin>,
            List<Map<String, dynamic>>
          >(
            vcpuPins,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneVcpuPin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vcpuScheds':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneVcpuSched>,
            List<Map<String, dynamic>>
          >(
            vcpuScheds,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneVcpuSched,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheTunes: pulumi.decodeOptionalInput(
        map['cacheTunes'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneCacheTune.fromMap),
      ),
      emulatorPeriod: pulumi.decodeOptionalInput(
        map['emulatorPeriod'],
        pulumi.decodeNumber,
      ),
      emulatorPin: pulumi.decodeOptionalObjectInput(
        map['emulatorPin'],
        DomainCpuTuneEmulatorPin.fromMap,
      ),
      emulatorQuota: pulumi.decodeOptionalInput(
        map['emulatorQuota'],
        pulumi.decodeNumber,
      ),
      emulatorSched: pulumi.decodeOptionalObjectInput(
        map['emulatorSched'],
        DomainCpuTuneEmulatorSched.fromMap,
      ),
      energyTunes: pulumi.decodeOptionalInput(
        map['energyTunes'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneEnergyTune.fromMap),
      ),
      globalPeriod: pulumi.decodeOptionalInput(
        map['globalPeriod'],
        pulumi.decodeNumber,
      ),
      globalQuota: pulumi.decodeOptionalInput(
        map['globalQuota'],
        pulumi.decodeNumber,
      ),
      ioThreadPeriod: pulumi.decodeOptionalInput(
        map['ioThreadPeriod'],
        pulumi.decodeNumber,
      ),
      ioThreadPins: pulumi.decodeOptionalInput(
        map['ioThreadPins'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneIoThreadPin.fromMap),
      ),
      ioThreadQuota: pulumi.decodeOptionalInput(
        map['ioThreadQuota'],
        pulumi.decodeNumber,
      ),
      ioThreadScheds: pulumi.decodeOptionalInput(
        map['ioThreadScheds'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneIoThreadSched.fromMap),
      ),
      memoryTunes: pulumi.decodeOptionalInput(
        map['memoryTunes'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneMemoryTune.fromMap),
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeNumber),
      quota: pulumi.decodeOptionalInput(map['quota'], pulumi.decodeNumber),
      shares: pulumi.decodeOptionalInput(map['shares'], pulumi.decodeNumber),
      vcpuPins: pulumi.decodeOptionalInput(
        map['vcpuPins'],
        (value) => pulumi.decodeObjectList(value, DomainCpuTuneVcpuPin.fromMap),
      ),
      vcpuScheds: pulumi.decodeOptionalInput(
        map['vcpuScheds'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneVcpuSched.fromMap),
      ),
    );
  }
}
