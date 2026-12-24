// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_update_shutdown.dart';

class const DomainUpdate({
  /// Experimental: request a guest shutdown and wait for shutoff before forcing a stop during update. Subject to change in future releases.
  final pulumi.Input<DomainUpdateShutdown?>? shutdown,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shutdown':
          ?pulumi.Input.mapOptionalInputValue<
            DomainUpdateShutdown,
            Map<String, dynamic>
          >(shutdown, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shutdown: pulumi.decodeOptionalObjectInput(
        map['shutdown'],
        DomainUpdateShutdown.fromMap,
      ),
    );
  }
}
