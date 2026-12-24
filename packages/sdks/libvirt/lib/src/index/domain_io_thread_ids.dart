// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_io_thread_ids_io_thread.dart';

class const DomainIoThreadIDs({
  /// Defines the individual I/O threads associated with the domain.
  final pulumi.Input<List<DomainIoThreadIDsIoThread>?>? ioThreads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ioThreads':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainIoThreadIDsIoThread>,
            List<Map<String, dynamic>>
          >(
            ioThreads,
            (value) =>
                pulumi.Input.encodeList<
                  DomainIoThreadIDsIoThread,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ioThreads: pulumi.decodeOptionalInput(
        map['ioThreads'],
        (value) =>
            pulumi.decodeObjectList(value, DomainIoThreadIDsIoThread.fromMap),
      ),
    );
  }
}
