// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_driver_io_threads.dart';
import 'domain_devices_disk_driver_metadata_cache.dart';
import 'domain_devices_disk_driver_statistics.dart';

class const DomainDevicesDiskDriver({
  /// Controls the Address Translation Services (ATS) for this disk device.
  final pulumi.Input<String?>? ats,

  /// Sets the caching mode for the disk, affecting performance characteristics.
  final pulumi.Input<String?>? cache,

  /// Configures whether copy-on-read functionality is enabled for the disk.
  final pulumi.Input<String?>? copyOnRead,

  /// Determines if zero-detect features are enabled for the disk's driver.
  final pulumi.Input<String?>? detectZeros,

  /// Controls the handling of discard operations by the disk driver.
  final pulumi.Input<String?>? discard,

  /// Indicates whether unreferenced blocks should be discarded.
  final pulumi.Input<String?>? discardNoUnref,

  /// Configures the policy for handling errors reported by the disk driver.
  final pulumi.Input<String?>? errorPolicy,

  /// Sets the event index for the disk driver, which can be used in event handling.
  final pulumi.Input<String?>? eventIdx,

  /// Configures the I/O threading model for the disk driver to optimize performance.
  final pulumi.Input<String?>? io,

  /// Sets the I/O event file descriptor for monitoring I/O operations on the disk.
  final pulumi.Input<String?>? ioEventFd,

  /// Specifies the I/O thread configuration for the disk driver.
  final pulumi.Input<double?>? ioThread,

  /// Configures the number of I/O threads used for this disk.
  final pulumi.Input<DomainDevicesDiskDriverIoThreads?>? ioThreads,

  /// Configures IOMMU support for the disk driver, affecting memory management.
  final pulumi.Input<String?>? iommu,

  /// Configures the metadata cache settings for the data store format within the backing store source.
  final pulumi.Input<DomainDevicesDiskDriverMetadataCache?>? metadataCache,

  /// Sets the name of the driver used for the disk device.
  final pulumi.Input<String?>? name,

  /// Configures whether the disk driver is packed, impacting performance and resource usage.
  final pulumi.Input<String?>? packed,

  /// Controls whether a page per virtqueue is used in the driver configuration.
  final pulumi.Input<String?>? pagePerVq,

  /// Sets the size of the I/O queue for the disk driver.
  final pulumi.Input<double?>? queueSize,

  /// Configures the number of queues for the disk driver, enhancing parallel processing.
  final pulumi.Input<double?>? queues,

  /// Sets the policy for handling read errors encountered by the disk driver.
  final pulumi.Input<String?>? rerrorPolicy,
  final pulumi.Input<DomainDevicesDiskDriverStatistics?>? statistics,

  /// Configures the driver type to control how the disk interfaces with the system.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ats': ?ats,
      'cache': ?cache,
      'copyOnRead': ?copyOnRead,
      'detectZeros': ?detectZeros,
      'discard': ?discard,
      'discardNoUnref': ?discardNoUnref,
      'errorPolicy': ?errorPolicy,
      'eventIdx': ?eventIdx,
      'io': ?io,
      'ioEventFd': ?ioEventFd,
      'ioThread': ?ioThread,
      'ioThreads':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskDriverIoThreads,
            Map<String, dynamic>
          >(ioThreads, (value) => value.toMap()),
      'iommu': ?iommu,
      'metadataCache':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskDriverMetadataCache,
            Map<String, dynamic>
          >(metadataCache, (value) => value.toMap()),
      'name': ?name,
      'packed': ?packed,
      'pagePerVq': ?pagePerVq,
      'queueSize': ?queueSize,
      'queues': ?queues,
      'rerrorPolicy': ?rerrorPolicy,
      'statistics':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskDriverStatistics,
            Map<String, dynamic>
          >(statistics, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ats: pulumi.decodeOptionalInput(map['ats'], pulumi.decodeString),
      cache: pulumi.decodeOptionalInput(map['cache'], pulumi.decodeString),
      copyOnRead: pulumi.decodeOptionalInput(
        map['copyOnRead'],
        pulumi.decodeString,
      ),
      detectZeros: pulumi.decodeOptionalInput(
        map['detectZeros'],
        pulumi.decodeString,
      ),
      discard: pulumi.decodeOptionalInput(map['discard'], pulumi.decodeString),
      discardNoUnref: pulumi.decodeOptionalInput(
        map['discardNoUnref'],
        pulumi.decodeString,
      ),
      errorPolicy: pulumi.decodeOptionalInput(
        map['errorPolicy'],
        pulumi.decodeString,
      ),
      eventIdx: pulumi.decodeOptionalInput(
        map['eventIdx'],
        pulumi.decodeString,
      ),
      io: pulumi.decodeOptionalInput(map['io'], pulumi.decodeString),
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
        DomainDevicesDiskDriverIoThreads.fromMap,
      ),
      iommu: pulumi.decodeOptionalInput(map['iommu'], pulumi.decodeString),
      metadataCache: pulumi.decodeOptionalObjectInput(
        map['metadataCache'],
        DomainDevicesDiskDriverMetadataCache.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeString),
      pagePerVq: pulumi.decodeOptionalInput(
        map['pagePerVq'],
        pulumi.decodeString,
      ),
      queueSize: pulumi.decodeOptionalInput(
        map['queueSize'],
        pulumi.decodeNumber,
      ),
      queues: pulumi.decodeOptionalInput(map['queues'], pulumi.decodeNumber),
      rerrorPolicy: pulumi.decodeOptionalInput(
        map['rerrorPolicy'],
        pulumi.decodeString,
      ),
      statistics: pulumi.decodeOptionalObjectInput(
        map['statistics'],
        DomainDevicesDiskDriverStatistics.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
