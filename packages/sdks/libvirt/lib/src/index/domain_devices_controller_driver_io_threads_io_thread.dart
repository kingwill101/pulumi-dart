// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_controller_driver_io_threads_io_thread_queue.dart';

class const DomainDevicesControllerDriverIoThreadsIoThread({
  /// Assigns a unique identifier to the I/O thread for the controller driver.
  required final pulumi.Input<double> id,

  /// Sets the configuration for I/O queues associated with the specific I/O thread of the controller driver.
  final pulumi.Input<
    List<DomainDevicesControllerDriverIoThreadsIoThreadQueue>?
  >?
  queues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'queues':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesControllerDriverIoThreadsIoThreadQueue>,
            List<Map<String, dynamic>>
          >(
            queues,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesControllerDriverIoThreadsIoThreadQueue,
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
          DomainDevicesControllerDriverIoThreadsIoThreadQueue.fromMap,
        ),
      ),
    );
  }
}
