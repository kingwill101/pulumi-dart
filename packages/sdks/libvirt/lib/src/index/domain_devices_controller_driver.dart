// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_controller_driver_io_threads.dart';

class const DomainDevicesControllerDriver({
  /// Enables or disables the Address Translation Services for the controller driver.
  final pulumi.Input<String?>? ats,

  /// Sets the number of commands that can be issued per Logical Unit Number (LUN) by the controller driver.
  final pulumi.Input<double?>? cmdPerLun,

  /// Configures the I/O event file descriptor settings for the controller driver, optimizing event handling.
  final pulumi.Input<String?>? ioEventFd,

  /// Specifies the I/O thread associated with the controller driver to improve efficiency.
  final pulumi.Input<double?>? ioThread,

  /// Allows the definition of multiple I/O threads for the controller driver.
  final pulumi.Input<DomainDevicesControllerDriverIoThreads?>? ioThreads,

  /// Enables or disables the I/O Memory Management Unit (IOMMU) for the controller driver.
  final pulumi.Input<String?>? iommu,

  /// Configures the maximum number of sectors that can be processed at once by the controller driver.
  final pulumi.Input<double?>? maxSectors,

  /// Enables or disables the packing of requests for the controller driver to improve efficiency.
  final pulumi.Input<String?>? packed,

  /// Configures whether to allocate a separate page for each Virtqueue (VQ) in the controller driver.
  final pulumi.Input<String?>? pagePerVq,

  /// Sets the number of queues that can be used by the controller driver.
  final pulumi.Input<double?>? queues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ats': ?ats,
      'cmdPerLun': ?cmdPerLun,
      'ioEventFd': ?ioEventFd,
      'ioThread': ?ioThread,
      'ioThreads':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerDriverIoThreads,
            Map<String, dynamic>
          >(ioThreads, (value) => value.toMap()),
      'iommu': ?iommu,
      'maxSectors': ?maxSectors,
      'packed': ?packed,
      'pagePerVq': ?pagePerVq,
      'queues': ?queues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ats: pulumi.decodeOptionalInput(map['ats'], pulumi.decodeString),
      cmdPerLun: pulumi.decodeOptionalInput(
        map['cmdPerLun'],
        pulumi.decodeNumber,
      ),
      ioEventFd: pulumi.decodeOptionalInput(
        map['ioEventFd'],
        pulumi.decodeString,
      ),
      ioThread: pulumi.decodeOptionalInput(
        map['ioThread'],
        pulumi.decodeNumber,
      ),
      ioThreads: pulumi.decodeOptionalObjectInput(
        map['ioThreads'],
        DomainDevicesControllerDriverIoThreads.fromMap,
      ),
      iommu: pulumi.decodeOptionalInput(map['iommu'], pulumi.decodeString),
      maxSectors: pulumi.decodeOptionalInput(
        map['maxSectors'],
        pulumi.decodeNumber,
      ),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeString),
      pagePerVq: pulumi.decodeOptionalInput(
        map['pagePerVq'],
        pulumi.decodeString,
      ),
      queues: pulumi.decodeOptionalInput(map['queues'], pulumi.decodeNumber),
    );
  }
}
