// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_controller_driver_io_threads_io_thread.dart';

class const DomainDevicesControllerDriverIoThreads({
  /// Configures details for a specific I/O thread associated with the controller driver.
  final pulumi.Input<List<DomainDevicesControllerDriverIoThreadsIoThread>?>?
  ioThreads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ioThreads':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesControllerDriverIoThreadsIoThread>,
            List<Map<String, dynamic>>
          >(
            ioThreads,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesControllerDriverIoThreadsIoThread,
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
          DomainDevicesControllerDriverIoThreadsIoThread.fromMap,
        ),
      ),
    );
  }
}
