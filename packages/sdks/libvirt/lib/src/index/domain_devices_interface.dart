// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_acpi.dart';
import 'domain_devices_interface_alias.dart';
import 'domain_devices_interface_backend.dart';
import 'domain_devices_interface_backend_domain.dart';
import 'domain_devices_interface_bandwidth.dart';
import 'domain_devices_interface_boot.dart';
import 'domain_devices_interface_coalesce.dart';
import 'domain_devices_interface_down_script.dart';
import 'domain_devices_interface_driver.dart';
import 'domain_devices_interface_filter_ref.dart';
import 'domain_devices_interface_guest.dart';
import 'domain_devices_interface_ip.dart';
import 'domain_devices_interface_link.dart';
import 'domain_devices_interface_mac.dart';
import 'domain_devices_interface_model.dart';
import 'domain_devices_interface_mtu.dart';
import 'domain_devices_interface_port_forward.dart';
import 'domain_devices_interface_port_options.dart';
import 'domain_devices_interface_rom.dart';
import 'domain_devices_interface_route.dart';
import 'domain_devices_interface_script.dart';
import 'domain_devices_interface_source.dart';
import 'domain_devices_interface_target.dart';
import 'domain_devices_interface_teaming.dart';
import 'domain_devices_interface_tune.dart';
import 'domain_devices_interface_virtual_port.dart';
import 'domain_devices_interface_vlan.dart';
import 'domain_devices_interface_wait_for_ip.dart';

class const DomainDevicesInterface({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesInterfaceAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesInterfaceAlias?>? alias,

  /// Configures the backend settings for the network interface.
  final pulumi.Input<DomainDevicesInterfaceBackend?>? backend,

  /// Specifies the backend domain associated with the interface, allowing for advanced network configurations.
  final pulumi.Input<DomainDevicesInterfaceBackendDomain?>? backendDomain,

  /// Configures bandwidth parameters for the interface, controlling the traffic shaping and quality of service settings.
  final pulumi.Input<DomainDevicesInterfaceBandwidth?>? bandwidth,

  /// Configures the boot settings for the redirected device, controlling its initialization at domain startup.
  final pulumi.Input<DomainDevicesInterfaceBoot?>? boot,

  /// Configures coalescing settings for the interface, optimizing the processing of network packets to reduce overhead and improve performance.
  final pulumi.Input<DomainDevicesInterfaceCoalesce?>? coalesce,

  /// Specifies a script to be executed when the interface is taken down, allowing for custom cleanup or configuration actions.
  final pulumi.Input<DomainDevicesInterfaceDownScript?>? downScript,

  /// Configures parameters for the interface driver, which manages the interaction between the virtual network interface and the guest OS.
  final pulumi.Input<DomainDevicesInterfaceDriver?>? driver,

  /// Specifies a reference to a filter associated with the network interface.
  final pulumi.Input<DomainDevicesInterfaceFilterRef?>? filterRef,

  /// Configures guest settings related to the network interface.
  final pulumi.Input<DomainDevicesInterfaceGuest?>? guest,

  /// Configures the IP settings for the network interface.
  final pulumi.Input<List<DomainDevicesInterfaceIp>?>? ips,

  /// Defines settings related to the link state of the network interface.
  final pulumi.Input<DomainDevicesInterfaceLink?>? link,

  /// Sets the MAC address for the network interface.
  final pulumi.Input<DomainDevicesInterfaceMac?>? mac,

  /// Indicates whether the interface is managed by libvirt.
  final pulumi.Input<bool?>? managed,

  /// Configures the model type of the network interface.
  final pulumi.Input<DomainDevicesInterfaceModel?>? model,

  /// Configures the maximum transmission unit size for the network interface.
  final pulumi.Input<DomainDevicesInterfaceMtu?>? mtu,

  /// Configures port forwarding settings for the network interface.
  final pulumi.Input<List<DomainDevicesInterfacePortForward>?>? portForwards,

  /// Configures additional options for network interface ports.
  final pulumi.Input<DomainDevicesInterfacePortOptions?>? portOptions,

  /// Defines the ROM configuration for the host device, allowing for BIOS settings and options.
  final pulumi.Input<DomainDevicesInterfaceRom?>? rom,

  /// Configures routing settings for the network interface.
  final pulumi.Input<List<DomainDevicesInterfaceRoute>?>? routes,

  /// Specifies a script to be executed when the interface is taken down, allowing for custom cleanup or configuration actions.
  final pulumi.Input<DomainDevicesInterfaceScript?>? script,

  /// Configures the source of the network interface, specifying how the interface connects to the network.
  final pulumi.Input<DomainDevicesInterfaceSource?>? source,

  /// Defines the target interface configuration for the virtual interface.
  final pulumi.Input<DomainDevicesInterfaceTarget?>? target,

  /// Configures the teaming settings for the PCI device.
  final pulumi.Input<DomainDevicesInterfaceTeaming?>? teaming,

  /// Configures whether to trust guest receive filters on the virtual interface.
  final pulumi.Input<String?>? trustGuestRxFilters,

  /// Provides tuning options for the network interface.
  final pulumi.Input<DomainDevicesInterfaceTune?>? tune,

  /// Configures the parameters for the virtual port associated with the interface.
  final pulumi.Input<DomainDevicesInterfaceVirtualPort?>? virtualPort,

  /// Configures VLAN settings for the virtual network interface.
  final pulumi.Input<DomainDevicesInterfaceVlan?>? vlan,
  final pulumi.Input<DomainDevicesInterfaceWaitForIp?>? waitForIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'backend':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceBackend,
            Map<String, dynamic>
          >(backend, (value) => value.toMap()),
      'backendDomain':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceBackendDomain,
            Map<String, dynamic>
          >(backendDomain, (value) => value.toMap()),
      'bandwidth':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceBandwidth,
            Map<String, dynamic>
          >(bandwidth, (value) => value.toMap()),
      'boot':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceBoot,
            Map<String, dynamic>
          >(boot, (value) => value.toMap()),
      'coalesce':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceCoalesce,
            Map<String, dynamic>
          >(coalesce, (value) => value.toMap()),
      'downScript':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceDownScript,
            Map<String, dynamic>
          >(downScript, (value) => value.toMap()),
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'filterRef':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceFilterRef,
            Map<String, dynamic>
          >(filterRef, (value) => value.toMap()),
      'guest':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceGuest,
            Map<String, dynamic>
          >(guest, (value) => value.toMap()),
      'ips':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesInterfaceIp>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesInterfaceIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'link':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceLink,
            Map<String, dynamic>
          >(link, (value) => value.toMap()),
      'mac':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceMac,
            Map<String, dynamic>
          >(mac, (value) => value.toMap()),
      'managed': ?managed,
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'mtu':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceMtu,
            Map<String, dynamic>
          >(mtu, (value) => value.toMap()),
      'portForwards':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesInterfacePortForward>,
            List<Map<String, dynamic>>
          >(
            portForwards,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesInterfacePortForward,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfacePortOptions,
            Map<String, dynamic>
          >(portOptions, (value) => value.toMap()),
      'rom':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceRom,
            Map<String, dynamic>
          >(rom, (value) => value.toMap()),
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesInterfaceRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesInterfaceRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'script':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceScript,
            Map<String, dynamic>
          >(script, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'teaming':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceTeaming,
            Map<String, dynamic>
          >(teaming, (value) => value.toMap()),
      'trustGuestRxFilters': ?trustGuestRxFilters,
      'tune':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceTune,
            Map<String, dynamic>
          >(tune, (value) => value.toMap()),
      'virtualPort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceVirtualPort,
            Map<String, dynamic>
          >(virtualPort, (value) => value.toMap()),
      'vlan':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceVlan,
            Map<String, dynamic>
          >(vlan, (value) => value.toMap()),
      'waitForIp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceWaitForIp,
            Map<String, dynamic>
          >(waitForIp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesInterfaceAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesInterfaceAlias.fromMap,
      ),
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        DomainDevicesInterfaceBackend.fromMap,
      ),
      backendDomain: pulumi.decodeOptionalObjectInput(
        map['backendDomain'],
        DomainDevicesInterfaceBackendDomain.fromMap,
      ),
      bandwidth: pulumi.decodeOptionalObjectInput(
        map['bandwidth'],
        DomainDevicesInterfaceBandwidth.fromMap,
      ),
      boot: pulumi.decodeOptionalObjectInput(
        map['boot'],
        DomainDevicesInterfaceBoot.fromMap,
      ),
      coalesce: pulumi.decodeOptionalObjectInput(
        map['coalesce'],
        DomainDevicesInterfaceCoalesce.fromMap,
      ),
      downScript: pulumi.decodeOptionalObjectInput(
        map['downScript'],
        DomainDevicesInterfaceDownScript.fromMap,
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesInterfaceDriver.fromMap,
      ),
      filterRef: pulumi.decodeOptionalObjectInput(
        map['filterRef'],
        DomainDevicesInterfaceFilterRef.fromMap,
      ),
      guest: pulumi.decodeOptionalObjectInput(
        map['guest'],
        DomainDevicesInterfaceGuest.fromMap,
      ),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) =>
            pulumi.decodeObjectList(value, DomainDevicesInterfaceIp.fromMap),
      ),
      link: pulumi.decodeOptionalObjectInput(
        map['link'],
        DomainDevicesInterfaceLink.fromMap,
      ),
      mac: pulumi.decodeOptionalObjectInput(
        map['mac'],
        DomainDevicesInterfaceMac.fromMap,
      ),
      managed: pulumi.decodeOptionalInput(map['managed'], pulumi.decodeBool),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        DomainDevicesInterfaceModel.fromMap,
      ),
      mtu: pulumi.decodeOptionalObjectInput(
        map['mtu'],
        DomainDevicesInterfaceMtu.fromMap,
      ),
      portForwards: pulumi.decodeOptionalInput(
        map['portForwards'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesInterfacePortForward.fromMap,
        ),
      ),
      portOptions: pulumi.decodeOptionalObjectInput(
        map['portOptions'],
        DomainDevicesInterfacePortOptions.fromMap,
      ),
      rom: pulumi.decodeOptionalObjectInput(
        map['rom'],
        DomainDevicesInterfaceRom.fromMap,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, DomainDevicesInterfaceRoute.fromMap),
      ),
      script: pulumi.decodeOptionalObjectInput(
        map['script'],
        DomainDevicesInterfaceScript.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesInterfaceSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesInterfaceTarget.fromMap,
      ),
      teaming: pulumi.decodeOptionalObjectInput(
        map['teaming'],
        DomainDevicesInterfaceTeaming.fromMap,
      ),
      trustGuestRxFilters: pulumi.decodeOptionalInput(
        map['trustGuestRxFilters'],
        pulumi.decodeString,
      ),
      tune: pulumi.decodeOptionalObjectInput(
        map['tune'],
        DomainDevicesInterfaceTune.fromMap,
      ),
      virtualPort: pulumi.decodeOptionalObjectInput(
        map['virtualPort'],
        DomainDevicesInterfaceVirtualPort.fromMap,
      ),
      vlan: pulumi.decodeOptionalObjectInput(
        map['vlan'],
        DomainDevicesInterfaceVlan.fromMap,
      ),
      waitForIp: pulumi.decodeOptionalObjectInput(
        map['waitForIp'],
        DomainDevicesInterfaceWaitForIp.fromMap,
      ),
    );
  }
}
