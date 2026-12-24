// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_driver_io_threads_io_thread_queue.dart';

class const DomainDevicesDiskDriverIoThreadsIoThread({
  /// Specifies the identifier for the I/O thread configuration.
  required final pulumi.Input<double> id,

  /// Sets the queues for the I/O thread to manage I/O requests.
  final pulumi.Input<List<DomainDevicesDiskDriverIoThreadsIoThreadQueue>?>?
  queues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'queues':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskDriverIoThreadsIoThreadQueue>,
            List<Map<String, dynamic>>
          >(
            queues,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskDriverIoThreadsIoThreadQueue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      queues: pulumi.decodeOptionalInput(
        map['queues'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskDriverIoThreadsIoThreadQueue.fromMap,
        ),
      ),
    );
  }
}
