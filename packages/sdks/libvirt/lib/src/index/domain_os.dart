// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_acpi.dart';
import 'domain_os_bios.dart';
import 'domain_os_boot_device.dart';
import 'domain_os_boot_menu.dart';
import 'domain_os_firmware_info.dart';
import 'domain_os_init_env.dart';
import 'domain_os_nv_ram.dart';
import 'domain_os_sm_bios.dart';
import 'domain_os_var_store.dart';

class const DomainOs({
  /// Enables or disables the ACPI (Advanced Configuration and Power Interface) support for the domain.
  final pulumi.Input<DomainOsAcpi?>? acpi,

  /// Configures BIOS settings for the domain, influencing its boot process and environment settings.
  final pulumi.Input<DomainOsBios?>? bios,

  /// Sets the boot devices that the domain uses during the boot process.
  final pulumi.Input<List<DomainOsBootDevice>?>? bootDevices,

  /// Configures the settings of the boot menu presented during startup.
  final pulumi.Input<DomainOsBootMenu?>? bootMenu,

  /// Provides additional command line arguments to pass to the guest OS kernel at boot.
  final pulumi.Input<String?>? cmdline,

  /// Specifies the device tree blob file to use for initializing the guest's device tree.
  final pulumi.Input<String?>? dtb,

  /// Defines the firmware configuration for the domain, such as BIOS or UEFI.
  final pulumi.Input<String?>? firmware,

  /// Contains information about the specific features of the firmware being used.
  final pulumi.Input<DomainOsFirmwareInfo?>? firmwareInfo,

  /// Specifies the init binary to execute when booting the domain in container mode.
  final pulumi.Input<String?>? init,

  /// Configures additional arguments to be passed to the init binary during boot.
  final pulumi.Input<List<String>?>? initArgs,

  /// Sets the directory where the init binary resides.
  final pulumi.Input<String?>? initDir,

  /// Configures environment variables to pass to the init process of the domain.
  final pulumi.Input<List<DomainOsInitEnv>?>? initEnvs,

  /// Sets the group that the init process should run under.
  final pulumi.Input<String?>? initGroup,

  /// Configures the user that the init process will run as within the domain.
  final pulumi.Input<String?>? initUser,

  /// Specifies the initial ramdisk image to be used at boot for the domain.
  final pulumi.Input<String?>? initrd,

  /// Sets the kernel image to boot into the domain.
  final pulumi.Input<String?>? kernel,

  /// Specifies the path to the bootloader or firmware loader for the domain.
  final pulumi.Input<String?>? loader,

  /// Indicates the format type of the loader (e.g., 'rom', 'elf').
  final pulumi.Input<String?>? loaderFormat,

  /// Configures whether the loader is mounted readonly or not.
  final pulumi.Input<String?>? loaderReadonly,

  /// Sets whether the loader operates in secure mode.
  final pulumi.Input<String?>? loaderSecure,

  /// Configures the loader to operate in stateless mode.
  final pulumi.Input<String?>? loaderStateless,

  /// Specifies the type of the loader (e.g., BIOS, UEFI).
  final pulumi.Input<String?>? loaderType,

  /// Defines configurations for the non-volatile RAM (NVRAM) settings for the domain.
  final pulumi.Input<DomainOsNvRam?>? nvRam,

  /// Configures the shim for the operating system in the domain.
  final pulumi.Input<String?>? shim,

  /// Configures the SMBIOS settings for the domain's operating system.
  final pulumi.Input<DomainOsSmBios?>? smBios,

  /// Specifies the type of operating system to be used by the domain.
  final pulumi.Input<String?>? type,

  /// Sets the architecture type for the operating system.
  final pulumi.Input<String?>? typeArch,

  /// Defines the machine type associated with the operating system.
  final pulumi.Input<String?>? typeMachine,
  final pulumi.Input<DomainOsVarStore?>? varStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'bios':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsBios,
            Map<String, dynamic>
          >(bios, (value) => value.toMap()),
      'bootDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsBootDevice>,
            List<Map<String, dynamic>>
          >(
            bootDevices,
            (value) =>
                pulumi.Input.encodeList<
                  DomainOsBootDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootMenu':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsBootMenu,
            Map<String, dynamic>
          >(bootMenu, (value) => value.toMap()),
      'cmdline': ?cmdline,
      'dtb': ?dtb,
      'firmware': ?firmware,
      'firmwareInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsFirmwareInfo,
            Map<String, dynamic>
          >(firmwareInfo, (value) => value.toMap()),
      'init': ?init,
      'initArgs': ?initArgs,
      'initDir': ?initDir,
      'initEnvs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsInitEnv>,
            List<Map<String, dynamic>>
          >(
            initEnvs,
            (value) =>
                pulumi.Input.encodeList<DomainOsInitEnv, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'initGroup': ?initGroup,
      'initUser': ?initUser,
      'initrd': ?initrd,
      'kernel': ?kernel,
      'loader': ?loader,
      'loaderFormat': ?loaderFormat,
      'loaderReadonly': ?loaderReadonly,
      'loaderSecure': ?loaderSecure,
      'loaderStateless': ?loaderStateless,
      'loaderType': ?loaderType,
      'nvRam':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRam,
            Map<String, dynamic>
          >(nvRam, (value) => value.toMap()),
      'shim': ?shim,
      'smBios':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsSmBios,
            Map<String, dynamic>
          >(smBios, (value) => value.toMap()),
      'type': ?type,
      'typeArch': ?typeArch,
      'typeMachine': ?typeMachine,
      'varStore':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsVarStore,
            Map<String, dynamic>
          >(varStore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(map['acpi'], DomainOsAcpi.fromMap),
      bios: pulumi.decodeOptionalObjectInput(map['bios'], DomainOsBios.fromMap),
      bootDevices: pulumi.decodeOptionalInput(
        map['bootDevices'],
        (value) => pulumi.decodeObjectList(value, DomainOsBootDevice.fromMap),
      ),
      bootMenu: pulumi.decodeOptionalObjectInput(
        map['bootMenu'],
        DomainOsBootMenu.fromMap,
      ),
      cmdline: pulumi.decodeOptionalInput(map['cmdline'], pulumi.decodeString),
      dtb: pulumi.decodeOptionalInput(map['dtb'], pulumi.decodeString),
      firmware: pulumi.decodeOptionalInput(
        map['firmware'],
        pulumi.decodeString,
      ),
      firmwareInfo: pulumi.decodeOptionalObjectInput(
        map['firmwareInfo'],
        DomainOsFirmwareInfo.fromMap,
      ),
      init: pulumi.decodeOptionalInput(map['init'], pulumi.decodeString),
      initArgs: pulumi.decodeOptionalInput(
        map['initArgs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      initDir: pulumi.decodeOptionalInput(map['initDir'], pulumi.decodeString),
      initEnvs: pulumi.decodeOptionalInput(
        map['initEnvs'],
        (value) => pulumi.decodeObjectList(value, DomainOsInitEnv.fromMap),
      ),
      initGroup: pulumi.decodeOptionalInput(
        map['initGroup'],
        pulumi.decodeString,
      ),
      initUser: pulumi.decodeOptionalInput(
        map['initUser'],
        pulumi.decodeString,
      ),
      initrd: pulumi.decodeOptionalInput(map['initrd'], pulumi.decodeString),
      kernel: pulumi.decodeOptionalInput(map['kernel'], pulumi.decodeString),
      loader: pulumi.decodeOptionalInput(map['loader'], pulumi.decodeString),
      loaderFormat: pulumi.decodeOptionalInput(
        map['loaderFormat'],
        pulumi.decodeString,
      ),
      loaderReadonly: pulumi.decodeOptionalInput(
        map['loaderReadonly'],
        pulumi.decodeString,
      ),
      loaderSecure: pulumi.decodeOptionalInput(
        map['loaderSecure'],
        pulumi.decodeString,
      ),
      loaderStateless: pulumi.decodeOptionalInput(
        map['loaderStateless'],
        pulumi.decodeString,
      ),
      loaderType: pulumi.decodeOptionalInput(
        map['loaderType'],
        pulumi.decodeString,
      ),
      nvRam: pulumi.decodeOptionalObjectInput(
        map['nvRam'],
        DomainOsNvRam.fromMap,
      ),
      shim: pulumi.decodeOptionalInput(map['shim'], pulumi.decodeString),
      smBios: pulumi.decodeOptionalObjectInput(
        map['smBios'],
        DomainOsSmBios.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeArch: pulumi.decodeOptionalInput(
        map['typeArch'],
        pulumi.decodeString,
      ),
      typeMachine: pulumi.decodeOptionalInput(
        map['typeMachine'],
        pulumi.decodeString,
      ),
      varStore: pulumi.decodeOptionalObjectInput(
        map['varStore'],
        DomainOsVarStore.fromMap,
      ),
    );
  }
}
