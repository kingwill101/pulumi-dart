// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_driver_guest.dart';
import 'domain_devices_interface_driver_host.dart';

class const DomainDevicesInterfaceDriver({
  /// Enables or disables Address Translation Services (ATS) for the interface driver, affecting how the interface processes addresses.
  final pulumi.Input<String?>? ats,

  /// Controls the event index for the interface driver, which can influence how events are processed and reported.
  final pulumi.Input<String?>? eventIdx,

  /// Sets parameters specific to the guest OS for interface driver configuration, allowing for optimizations tailored to the guest environment.
  final pulumi.Input<DomainDevicesInterfaceDriverGuest?>? guest,

  /// Configures parameters specific to the host for interface driver settings, influencing how the host interacts with the interface.
  final pulumi.Input<DomainDevicesInterfaceDriverHost?>? host,

  /// Configures the use of I/O event file descriptors for the interface driver, impacting how I/O operations are managed.
  final pulumi.Input<String?>? ioEventFd,

  /// Enables or disables Input/Output Memory Management Unit (IOMMU) support for the interface driver, which affects memory management for I/O operations.
  final pulumi.Input<String?>? iommu,

  /// Specifies the name of the driver associated with the interface, allowing for custom driver configurations.
  final pulumi.Input<String?>? name,

  /// Configures whether packed ring support is enabled or disabled for the driver, impacting how packet data is managed.
  final pulumi.Input<String?>? packed,

  /// Enables or disables the page per virtual queue feature for the driver, influencing memory management for packet queues.
  final pulumi.Input<String?>? pagePerVq,

  /// Sets the number of queues for the driver, which can enhance performance by distributing traffic across multiple processing paths.
  final pulumi.Input<double?>? queues,

  /// Enables or disables Receive Side Scaling (RSS) for the driver, allowing for better distribution of incoming traffic across CPUs.
  final pulumi.Input<String?>? rss,

  /// Controls whether RSS hash reporting is enabled for the driver, influencing how hash values for packet routing are handled.
  final pulumi.Input<String?>? rssHashReport,

  /// Configures the size of the receive queue for the driver, impacting how packets are buffered during reception.
  final pulumi.Input<double?>? rxQueueSize,

  /// Configures the transmission mode for the network interface driver.
  final pulumi.Input<String?>? txMode,

  /// Sets the size of the transmit queue for the network interface driver.
  final pulumi.Input<double?>? txQueueSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ats': ?ats,
      'eventIdx': ?eventIdx,
      'guest':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceDriverGuest,
            Map<String, dynamic>
          >(guest, (value) => value.toMap()),
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceDriverHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'ioEventFd': ?ioEventFd,
      'iommu': ?iommu,
      'name': ?name,
      'packed': ?packed,
      'pagePerVq': ?pagePerVq,
      'queues': ?queues,
      'rss': ?rss,
      'rssHashReport': ?rssHashReport,
      'rxQueueSize': ?rxQueueSize,
      'txMode': ?txMode,
      'txQueueSize': ?txQueueSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ats: pulumi.decodeOptionalInput(map['ats'], pulumi.decodeString),
      eventIdx: pulumi.decodeOptionalInput(
        map['eventIdx'],
        pulumi.decodeString,
      ),
      guest: pulumi.decodeOptionalObjectInput(
        map['guest'],
        DomainDevicesInterfaceDriverGuest.fromMap,
      ),
      host: pulumi.decodeOptionalObjectInput(
        map['host'],
        DomainDevicesInterfaceDriverHost.fromMap,
      ),
      ioEventFd: pulumi.decodeOptionalInput(
        map['ioEventFd'],
        pulumi.decodeString,
      ),
      iommu: pulumi.decodeOptionalInput(map['iommu'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeString),
      pagePerVq: pulumi.decodeOptionalInput(
        map['pagePerVq'],
        pulumi.decodeString,
      ),
      queues: pulumi.decodeOptionalInput(map['queues'], pulumi.decodeNumber),
      rss: pulumi.decodeOptionalInput(map['rss'], pulumi.decodeString),
      rssHashReport: pulumi.decodeOptionalInput(
        map['rssHashReport'],
        pulumi.decodeString,
      ),
      rxQueueSize: pulumi.decodeOptionalInput(
        map['rxQueueSize'],
        pulumi.decodeNumber,
      ),
      txMode: pulumi.decodeOptionalInput(map['txMode'], pulumi.decodeString),
      txQueueSize: pulumi.decodeOptionalInput(
        map['txQueueSize'],
        pulumi.decodeNumber,
      ),
    );
  }
}
