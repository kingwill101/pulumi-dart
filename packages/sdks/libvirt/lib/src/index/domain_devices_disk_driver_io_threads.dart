// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_driver_io_threads_io_thread.dart';

class const DomainDevicesDiskDriverIoThreads({
  /// Defines individual I/O thread settings for the disk.
  final pulumi.Input<List<DomainDevicesDiskDriverIoThreadsIoThread>?>?
  ioThreads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ioThreads':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskDriverIoThreadsIoThread>,
            List<Map<String, dynamic>>
          >(
            ioThreads,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskDriverIoThreadsIoThread,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ioThreads: pulumi.decodeOptionalInput(
        map['ioThreads'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskDriverIoThreadsIoThread.fromMap,
        ),
      ),
    );
  }
}
