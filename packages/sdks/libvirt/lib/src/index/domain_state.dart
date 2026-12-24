// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_bhyve_commandline.dart';
import 'domain_block_io_tune.dart';
import 'domain_clock.dart';
import 'domain_cpu.dart';
import 'domain_cpu_tune.dart';
import 'domain_create.dart';
import 'domain_default_io_thread.dart';
import 'domain_destroy.dart';
import 'domain_devices.dart';
import 'domain_features.dart';
import 'domain_id_map.dart';
import 'domain_io_thread_ids.dart';
import 'domain_iommufd.dart';
import 'domain_key_wrap.dart';
import 'domain_launch_security.dart';
import 'domain_lxc_namespace.dart';
import 'domain_memory_backing.dart';
import 'domain_memory_tune.dart';
import 'domain_metadata.dart';
import 'domain_numa_tune.dart';
import 'domain_os.dart';
import 'domain_perf.dart';
import 'domain_pm.dart';
import 'domain_qemu_capabilities.dart';
import 'domain_qemu_commandline.dart';
import 'domain_qemu_deprecation.dart';
import 'domain_qemu_override.dart';
import 'domain_resource.dart';
import 'domain_sec_label.dart';
import 'domain_sys_info.dart';
import 'domain_throttle_groups.dart';
import 'domain_update.dart';
import 'domain_vcpus.dart';
import 'domain_xen_commandline.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// Whether the domain should be started automatically when the host boots.
  final pulumi.Input<bool?>? autostart,

  /// Configures bhyve-specific command-line passthrough for a domain, allowing extra arguments and environment variables to be appended through the bhyve XML namespace.
  final pulumi.Input<DomainBhyveCommandline?>? bhyveCommandline,

  /// Configures block I/O tuning parameters for the domain, allowing control over I/O performance settings.
  final pulumi.Input<DomainBlockIoTune?>? blockIoTune,

  /// Specifies the bootloader that the domain uses to boot the operating system.
  final pulumi.Input<String?>? bootloader,

  /// Defines arguments passed to the bootloader during the boot process.
  final pulumi.Input<String?>? bootloaderArgs,

  /// Configures the timing settings for the domain's virtual clock.
  final pulumi.Input<DomainClock?>? clock,

  /// CPU allocation and topology configuration
  final pulumi.Input<DomainCpu?>? cpu,

  /// Configures CPU tuning options that affect performance management for the domain.
  final pulumi.Input<DomainCpuTune?>? cpuTune,

  /// Start behavior flags passed to libvirt when running is true.
  final pulumi.Input<DomainCreate?>? create,

  /// Specifies the current amount of memory assigned to the domain, impacting its operational capacity and performance.
  final pulumi.Input<double?>? currentMemory,

  /// Defines the unit of measurement for the current memory assigned to the domain, ensuring clarity in memory specifications.
  final pulumi.Input<String?>? currentMemoryUnit,

  /// Sets the default IO thread configuration for the domain, facilitating efficient management of IO operations.
  final pulumi.Input<DomainDefaultIoThread?>? defaultIoThread,

  /// Provides a human-readable description of the domain, assisting in the identification and documentation of domain settings.
  final pulumi.Input<String?>? description,
  final pulumi.Input<DomainDestroy?>? destroy,

  /// Devices provided to the guest domain
  final pulumi.Input<DomainDevices?>? devices,

  /// Exposes the numeric domain ID assigned by libvirt at runtime; this value is computed by libvirt and is read-only.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#element-and-attribute-overview&gt;
  final pulumi.Input<double?>? domainId,

  /// Hypervisor features that can be toggled on/off
  final pulumi.Input<DomainFeatures?>? features,

  /// Holds the generation ID for the domain, used to track configuration changes and provide uniqueness.
  final pulumi.Input<String?>? genId,

  /// Sets a unique identifier for the hardware of the domain, allowing system management tools to refer to it distinctly.
  final pulumi.Input<String?>? hwuuid,

  /// Configures the mapping of user IDs for the domain, allowing control over user permissions and access.
  final pulumi.Input<DomainIdMap?>? idMap,

  /// Configures the identification of I/O threads used by the domain.
  final pulumi.Input<DomainIoThreadIDs?>? ioThreadIDs,

  /// Sets the number of I/O threads allocated to the domain for processing.
  final pulumi.Input<double?>? ioThreads,
  final pulumi.Input<DomainIommufd?>? iommufd,

  /// Configures key wrapping for cryptographic operations in the domain.
  final pulumi.Input<DomainKeyWrap?>? keyWrap,

  /// Configures launch security features for the domain to protect sensitive information.
  final pulumi.Input<DomainLaunchSecurity?>? launchSecurity,

  /// Configures inherited Linux namespaces for LXC guests, allowing selected namespaces to be shared with another process or namespace provider.
  final pulumi.Input<DomainLxcNamespace?>? lxcNamespace,

  /// Configures the maximum memory allocation for the domain at boot time.
  final pulumi.Input<double?>? maximumMemory,

  /// Configures the total number of memory slots that can be used in the domain.
  final pulumi.Input<double?>? maximumMemorySlots,

  /// Sets the unit for maximum memory allocation in the domain configuration.
  final pulumi.Input<String?>? maximumMemoryUnit,

  /// Maximum memory allocation for the guest at boot time
  final pulumi.Input<double?>? memory,

  /// Configures how the guest’s RAM is backed by host memory, including huge pages, locking, sharing, access policy, allocation policy, and discard behavior.
  final pulumi.Input<DomainMemoryBacking?>? memoryBacking,

  /// Controls whether guest memory is included in the core dump when the domain crashes, by setting the memory attribute (dumpCore) on the domain element; valid values are user-provided according to libvirt’s dumpCore policy (e.g. enabling or disabling memory dumping).
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#memory-allocation&gt;
  final pulumi.Input<String?>? memoryDumpCore,

  /// Configures memory tuning parameters for the guest, including soft, hard, and swap limits and minimum guarantees.
  final pulumi.Input<DomainMemoryTune?>? memoryTune,

  /// Sets the unit for the domain’s main memory value, typically as a memory size unit such as KiB, MiB, or GiB; the string is user-provided and must match libvirt’s accepted memory units.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#memory-allocation&gt;
  final pulumi.Input<String?>? memoryUnit,

  /// Configures an arbitrary metadata block associated with the domain, typically used to store application- or tool-specific XML or other structured data.
  final pulumi.Input<DomainMetadata?>? metadata,

  /// Configures the name of the domain, which should be unique within the host environment.
  final pulumi.Input<String?>? name,

  /// Configures NUMA policy for the domain process and its memory, controlling how guest CPUs and memory are placed on host NUMA nodes.
  final pulumi.Input<DomainNumaTune?>? numaTune,

  /// Sets the action libvirt takes when the guest crashes; valid values include "destroy", "restart", "preserve", "coredump-destroy", "coredump-restart", "rename-restart", "ignore", or "pause". Example: "coredump-restart" keeps a crash dump and then restarts the domain.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#events-configuration&gt;
  final pulumi.Input<String?>? onCrash,

  /// Sets the action libvirt takes when the guest issues a poweroff/shutdown; valid values include "destroy", "restart", "preserve", or "rename-restart". If unset, the hypervisor default is used.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#events-configuration&gt;
  final pulumi.Input<String?>? onPoweroff,

  /// Sets the action libvirt takes when the guest reboots; valid values include "destroy", "restart", "preserve", "rename-restart", "ignore", or "pause". If unset, the hypervisor default is used.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#events-configuration&gt;
  final pulumi.Input<String?>? onReboot,

  /// Groups configuration of how the guest operating system is booted, including firmware, BIOS, boot devices, kernel parameters, and related options. All sub-attributes are optional and user-provided.
  final pulumi.Input<DomainOs?>? os,

  /// Enables configuration of performance monitoring events exposed to the guest and collected by the hypervisor.
  final pulumi.Input<DomainPerf?>? perf,

  /// Configures power management behavior advertised to the guest, such as support for suspend-to-RAM and suspend-to-disk.
  final pulumi.Input<DomainPm?>? pm,

  /// Configures QEMU capability toggles through the QEMU namespace, allowing named capabilities to be explicitly added to or removed from the launched device model.
  final pulumi.Input<DomainQemuCapabilities?>? qemuCapabilities,

  /// Configures QEMU-specific command-line passthrough for a domain, allowing explicit extra arguments and environment variables to be passed through the dedicated QEMU XML namespace.
  final pulumi.Input<DomainQemuCommandline?>? qemuCommandline,

  /// Configures the QEMU namespace deprecation behavior for the domain.
  final pulumi.Input<DomainQemuDeprecation?>? qemuDeprecation,

  /// Configures QEMU frontend property overrides in the QEMU namespace, targeting specific devices by alias and setting named frontend properties.
  final pulumi.Input<DomainQemuOverride?>? qemuOverride,

  /// Groups resource-partitioning settings that associate the domain with hypervisor-specific resource partitions or classes.
  final pulumi.Input<DomainResource?>? resource,

  /// Whether the domain should be started after creation.
  final pulumi.Input<bool?>? running,

  /// Configures one security label configuration for the domain, controlling how a security driver (such as SELinux or DAC) labels and isolates the domain and its resources.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#security-label&gt;
  final pulumi.Input<List<DomainSecLabel>?>? secLabels,

  /// Configures system information presented to the guest (such as SMBIOS and fw_cfg data), allowing customization of what hardware/firmware details the guest sees.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#smbios-system-information&gt;
  final pulumi.Input<List<DomainSysInfo>?>? sysInfos,

  /// Enables configuration of one or more named disk I/O throttle groups that can be referenced by disk `throttlefilters` to apply shared I/O rate limits.
  final pulumi.Input<DomainThrottleGroups?>? throttleGroups,

  /// Sets a human‑readable title for the domain, which is user‑provided free text and may be used by management tools but has no functional effect on the guest.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#general-metadata&gt;
  final pulumi.Input<String?>? title,

  /// Sets the type of domain, specifying which hypervisor is to be used for running the virtual machine.
  final pulumi.Input<String?>? type,
  final pulumi.Input<DomainUpdate?>? update,

  /// Sets the domain’s UUID; if omitted libvirt generates one, and any provided value must be a valid RFC‑4122‑style UUID string.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#general-metadata&gt;
  final pulumi.Input<String?>? uuid,

  /// Sets the maximum number of virtual CPUs configured for the guest, as a positive integer within the hypervisor’s supported range (for example 1–255).
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#cpu-allocation&gt;
  final pulumi.Input<double?>? vcpu,

  /// Sets the optional CPU affinity for all vCPUs using a cpuset expression (for example "0-3,8"), corresponding to the vcpu element’s cpuset attribute.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#cpu-allocation&gt;
  final pulumi.Input<String?>? vcpuCpuset,

  /// Sets the number of vCPUs that are initially online at boot via the vcpu element’s current attribute, as a positive integer not exceeding domain.vcpu.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#cpu-allocation&gt;
  final pulumi.Input<double?>? vcpuCurrent,

  /// Sets the vCPU placement policy via the vcpu element’s placement attribute, typically "static" or "auto", controlling whether libvirt chooses NUMA/CPU placement automatically.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#cpu-allocation&gt;
  final pulumi.Input<String?>? vcpuPlacement,

  /// Enables per‑vCPU configuration; when present, it contains one or more vcpu entries that can individually control online state and pinning.
  final pulumi.Input<DomainVcpus?>? vcpus,

  /// Sets the VMware datacenter path associated with the domain when using the VMware driver, matching the datacenter-oriented path conventions used by libvirt `vpx://` connections.
  ///
  /// See: &lt;https://libvirt.org/drvesx.html&gt;
  final pulumi.Input<String?>? vmwareDataCenterPath,

  /// Configures Xen-specific command-line passthrough to the qemu device model, using the Xen XML namespace for additional arguments.
  final pulumi.Input<DomainXenCommandline?>? xenCommandline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autostart': ?autostart,
      'bhyveCommandline':
          ?pulumi.Input.mapOptionalInputValue<
            DomainBhyveCommandline,
            Map<String, dynamic>
          >(bhyveCommandline, (value) => value.toMap()),
      'blockIoTune':
          ?pulumi.Input.mapOptionalInputValue<
            DomainBlockIoTune,
            Map<String, dynamic>
          >(blockIoTune, (value) => value.toMap()),
      'bootloader': ?bootloader,
      'bootloaderArgs': ?bootloaderArgs,
      'clock':
          ?pulumi.Input.mapOptionalInputValue<
            DomainClock,
            Map<String, dynamic>
          >(clock, (value) => value.toMap()),
      'cpu':
          ?pulumi.Input.mapOptionalInputValue<DomainCpu, Map<String, dynamic>>(
            cpu,
            (value) => value.toMap(),
          ),
      'cpuTune':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuTune,
            Map<String, dynamic>
          >(cpuTune, (value) => value.toMap()),
      'create':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCreate,
            Map<String, dynamic>
          >(create, (value) => value.toMap()),
      'currentMemory': ?currentMemory,
      'currentMemoryUnit': ?currentMemoryUnit,
      'defaultIoThread':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultIoThread,
            Map<String, dynamic>
          >(defaultIoThread, (value) => value.toMap()),
      'description': ?description,
      'destroy':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDestroy,
            Map<String, dynamic>
          >(destroy, (value) => value.toMap()),
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevices,
            Map<String, dynamic>
          >(devices, (value) => value.toMap()),
      'domainId': ?domainId,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeatures,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'genId': ?genId,
      'hwuuid': ?hwuuid,
      'idMap':
          ?pulumi.Input.mapOptionalInputValue<
            DomainIdMap,
            Map<String, dynamic>
          >(idMap, (value) => value.toMap()),
      'ioThreadIDs':
          ?pulumi.Input.mapOptionalInputValue<
            DomainIoThreadIDs,
            Map<String, dynamic>
          >(ioThreadIDs, (value) => value.toMap()),
      'ioThreads': ?ioThreads,
      'iommufd':
          ?pulumi.Input.mapOptionalInputValue<
            DomainIommufd,
            Map<String, dynamic>
          >(iommufd, (value) => value.toMap()),
      'keyWrap':
          ?pulumi.Input.mapOptionalInputValue<
            DomainKeyWrap,
            Map<String, dynamic>
          >(keyWrap, (value) => value.toMap()),
      'launchSecurity':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLaunchSecurity,
            Map<String, dynamic>
          >(launchSecurity, (value) => value.toMap()),
      'lxcNamespace':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLxcNamespace,
            Map<String, dynamic>
          >(lxcNamespace, (value) => value.toMap()),
      'maximumMemory': ?maximumMemory,
      'maximumMemorySlots': ?maximumMemorySlots,
      'maximumMemoryUnit': ?maximumMemoryUnit,
      'memory': ?memory,
      'memoryBacking':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMemoryBacking,
            Map<String, dynamic>
          >(memoryBacking, (value) => value.toMap()),
      'memoryDumpCore': ?memoryDumpCore,
      'memoryTune':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMemoryTune,
            Map<String, dynamic>
          >(memoryTune, (value) => value.toMap()),
      'memoryUnit': ?memoryUnit,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'name': ?name,
      'numaTune':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNumaTune,
            Map<String, dynamic>
          >(numaTune, (value) => value.toMap()),
      'onCrash': ?onCrash,
      'onPoweroff': ?onPoweroff,
      'onReboot': ?onReboot,
      'os': ?pulumi.Input.mapOptionalInputValue<DomainOs, Map<String, dynamic>>(
        os,
        (value) => value.toMap(),
      ),
      'perf':
          ?pulumi.Input.mapOptionalInputValue<DomainPerf, Map<String, dynamic>>(
            perf,
            (value) => value.toMap(),
          ),
      'pm': ?pulumi.Input.mapOptionalInputValue<DomainPm, Map<String, dynamic>>(
        pm,
        (value) => value.toMap(),
      ),
      'qemuCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            DomainQemuCapabilities,
            Map<String, dynamic>
          >(qemuCapabilities, (value) => value.toMap()),
      'qemuCommandline':
          ?pulumi.Input.mapOptionalInputValue<
            DomainQemuCommandline,
            Map<String, dynamic>
          >(qemuCommandline, (value) => value.toMap()),
      'qemuDeprecation':
          ?pulumi.Input.mapOptionalInputValue<
            DomainQemuDeprecation,
            Map<String, dynamic>
          >(qemuDeprecation, (value) => value.toMap()),
      'qemuOverride':
          ?pulumi.Input.mapOptionalInputValue<
            DomainQemuOverride,
            Map<String, dynamic>
          >(qemuOverride, (value) => value.toMap()),
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            DomainResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'running': ?running,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<DomainSecLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sysInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainSysInfo>,
            List<Map<String, dynamic>>
          >(
            sysInfos,
            (value) =>
                pulumi.Input.encodeList<DomainSysInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'throttleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            DomainThrottleGroups,
            Map<String, dynamic>
          >(throttleGroups, (value) => value.toMap()),
      'title': ?title,
      'type': ?type,
      'update':
          ?pulumi.Input.mapOptionalInputValue<
            DomainUpdate,
            Map<String, dynamic>
          >(update, (value) => value.toMap()),
      'uuid': ?uuid,
      'vcpu': ?vcpu,
      'vcpuCpuset': ?vcpuCpuset,
      'vcpuCurrent': ?vcpuCurrent,
      'vcpuPlacement': ?vcpuPlacement,
      'vcpus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainVcpus,
            Map<String, dynamic>
          >(vcpus, (value) => value.toMap()),
      'vmwareDataCenterPath': ?vmwareDataCenterPath,
      'xenCommandline':
          ?pulumi.Input.mapOptionalInputValue<
            DomainXenCommandline,
            Map<String, dynamic>
          >(xenCommandline, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autostart: pulumi.decodeOptionalInput(
        map['autostart'],
        pulumi.decodeBool,
      ),
      bhyveCommandline: pulumi.decodeOptionalObjectInput(
        map['bhyveCommandline'],
        DomainBhyveCommandline.fromMap,
      ),
      blockIoTune: pulumi.decodeOptionalObjectInput(
        map['blockIoTune'],
        DomainBlockIoTune.fromMap,
      ),
      bootloader: pulumi.decodeOptionalInput(
        map['bootloader'],
        pulumi.decodeString,
      ),
      bootloaderArgs: pulumi.decodeOptionalInput(
        map['bootloaderArgs'],
        pulumi.decodeString,
      ),
      clock: pulumi.decodeOptionalObjectInput(
        map['clock'],
        DomainClock.fromMap,
      ),
      cpu: pulumi.decodeOptionalObjectInput(map['cpu'], DomainCpu.fromMap),
      cpuTune: pulumi.decodeOptionalObjectInput(
        map['cpuTune'],
        DomainCpuTune.fromMap,
      ),
      create: pulumi.decodeOptionalObjectInput(
        map['create'],
        DomainCreate.fromMap,
      ),
      currentMemory: pulumi.decodeOptionalInput(
        map['currentMemory'],
        pulumi.decodeNumber,
      ),
      currentMemoryUnit: pulumi.decodeOptionalInput(
        map['currentMemoryUnit'],
        pulumi.decodeString,
      ),
      defaultIoThread: pulumi.decodeOptionalObjectInput(
        map['defaultIoThread'],
        DomainDefaultIoThread.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destroy: pulumi.decodeOptionalObjectInput(
        map['destroy'],
        DomainDestroy.fromMap,
      ),
      devices: pulumi.decodeOptionalObjectInput(
        map['devices'],
        DomainDevices.fromMap,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeNumber,
      ),
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        DomainFeatures.fromMap,
      ),
      genId: pulumi.decodeOptionalInput(map['genId'], pulumi.decodeString),
      hwuuid: pulumi.decodeOptionalInput(map['hwuuid'], pulumi.decodeString),
      idMap: pulumi.decodeOptionalObjectInput(
        map['idMap'],
        DomainIdMap.fromMap,
      ),
      ioThreadIDs: pulumi.decodeOptionalObjectInput(
        map['ioThreadIDs'],
        DomainIoThreadIDs.fromMap,
      ),
      ioThreads: pulumi.decodeOptionalInput(
        map['ioThreads'],
        pulumi.decodeNumber,
      ),
      iommufd: pulumi.decodeOptionalObjectInput(
        map['iommufd'],
        DomainIommufd.fromMap,
      ),
      keyWrap: pulumi.decodeOptionalObjectInput(
        map['keyWrap'],
        DomainKeyWrap.fromMap,
      ),
      launchSecurity: pulumi.decodeOptionalObjectInput(
        map['launchSecurity'],
        DomainLaunchSecurity.fromMap,
      ),
      lxcNamespace: pulumi.decodeOptionalObjectInput(
        map['lxcNamespace'],
        DomainLxcNamespace.fromMap,
      ),
      maximumMemory: pulumi.decodeOptionalInput(
        map['maximumMemory'],
        pulumi.decodeNumber,
      ),
      maximumMemorySlots: pulumi.decodeOptionalInput(
        map['maximumMemorySlots'],
        pulumi.decodeNumber,
      ),
      maximumMemoryUnit: pulumi.decodeOptionalInput(
        map['maximumMemoryUnit'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeNumber),
      memoryBacking: pulumi.decodeOptionalObjectInput(
        map['memoryBacking'],
        DomainMemoryBacking.fromMap,
      ),
      memoryDumpCore: pulumi.decodeOptionalInput(
        map['memoryDumpCore'],
        pulumi.decodeString,
      ),
      memoryTune: pulumi.decodeOptionalObjectInput(
        map['memoryTune'],
        DomainMemoryTune.fromMap,
      ),
      memoryUnit: pulumi.decodeOptionalInput(
        map['memoryUnit'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        DomainMetadata.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numaTune: pulumi.decodeOptionalObjectInput(
        map['numaTune'],
        DomainNumaTune.fromMap,
      ),
      onCrash: pulumi.decodeOptionalInput(map['onCrash'], pulumi.decodeString),
      onPoweroff: pulumi.decodeOptionalInput(
        map['onPoweroff'],
        pulumi.decodeString,
      ),
      onReboot: pulumi.decodeOptionalInput(
        map['onReboot'],
        pulumi.decodeString,
      ),
      os: pulumi.decodeOptionalObjectInput(map['os'], DomainOs.fromMap),
      perf: pulumi.decodeOptionalObjectInput(map['perf'], DomainPerf.fromMap),
      pm: pulumi.decodeOptionalObjectInput(map['pm'], DomainPm.fromMap),
      qemuCapabilities: pulumi.decodeOptionalObjectInput(
        map['qemuCapabilities'],
        DomainQemuCapabilities.fromMap,
      ),
      qemuCommandline: pulumi.decodeOptionalObjectInput(
        map['qemuCommandline'],
        DomainQemuCommandline.fromMap,
      ),
      qemuDeprecation: pulumi.decodeOptionalObjectInput(
        map['qemuDeprecation'],
        DomainQemuDeprecation.fromMap,
      ),
      qemuOverride: pulumi.decodeOptionalObjectInput(
        map['qemuOverride'],
        DomainQemuOverride.fromMap,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        DomainResource.fromMap,
      ),
      running: pulumi.decodeOptionalInput(map['running'], pulumi.decodeBool),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(value, DomainSecLabel.fromMap),
      ),
      sysInfos: pulumi.decodeOptionalInput(
        map['sysInfos'],
        (value) => pulumi.decodeObjectList(value, DomainSysInfo.fromMap),
      ),
      throttleGroups: pulumi.decodeOptionalObjectInput(
        map['throttleGroups'],
        DomainThrottleGroups.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      update: pulumi.decodeOptionalObjectInput(
        map['update'],
        DomainUpdate.fromMap,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      vcpu: pulumi.decodeOptionalInput(map['vcpu'], pulumi.decodeNumber),
      vcpuCpuset: pulumi.decodeOptionalInput(
        map['vcpuCpuset'],
        pulumi.decodeString,
      ),
      vcpuCurrent: pulumi.decodeOptionalInput(
        map['vcpuCurrent'],
        pulumi.decodeNumber,
      ),
      vcpuPlacement: pulumi.decodeOptionalInput(
        map['vcpuPlacement'],
        pulumi.decodeString,
      ),
      vcpus: pulumi.decodeOptionalObjectInput(
        map['vcpus'],
        DomainVcpus.fromMap,
      ),
      vmwareDataCenterPath: pulumi.decodeOptionalInput(
        map['vmwareDataCenterPath'],
        pulumi.decodeString,
      ),
      xenCommandline: pulumi.decodeOptionalObjectInput(
        map['xenCommandline'],
        DomainXenCommandline.fromMap,
      ),
    );
  }
}
