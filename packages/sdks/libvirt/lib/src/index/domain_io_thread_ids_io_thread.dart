// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_io_thread_ids_io_thread_poll.dart';

class const DomainIoThreadIDsIoThread({
  /// Sets the identifier for a specific I/O thread in the domain.
  required final pulumi.Input<double> id,

  /// Configures whether polling is enabled for a specific I/O thread.
  final pulumi.Input<DomainIoThreadIDsIoThreadPoll?>? poll,

  /// Configures the maximum number of I/O threads for the domain.
  final pulumi.Input<double?>? poolMax,

  /// Configures the minimum number of I/O threads for the domain.
  final pulumi.Input<double?>? poolMin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'poll':
          ?pulumi.Input.mapOptionalInputValue<
            DomainIoThreadIDsIoThreadPoll,
            Map<String, dynamic>
          >(poll, (value) => value.toMap()),
      'poolMax': ?poolMax,
      'poolMin': ?poolMin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      poll: pulumi.decodeOptionalObjectInput(
        map['poll'],
        DomainIoThreadIDsIoThreadPoll.fromMap,
      ),
      poolMax: pulumi.decodeOptionalInput(map['poolMax'], pulumi.decodeNumber),
      poolMin: pulumi.decodeOptionalInput(map['poolMin'], pulumi.decodeNumber),
    );
  }
}
