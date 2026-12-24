// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_destroy_shutdown.dart';

class const DomainDestroy({
  /// Experimental: request graceful behavior when using DomainDestroyFlags during domain stop. Subject to change in future releases.
  final pulumi.Input<bool?>? graceful,

  /// Experimental: request a guest shutdown and wait for shutoff before undefine. Subject to change in future releases.
  final pulumi.Input<DomainDestroyShutdown?>? shutdown,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graceful': ?graceful,
      'shutdown':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDestroyShutdown,
            Map<String, dynamic>
          >(shutdown, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graceful: pulumi.decodeOptionalInput(map['graceful'], pulumi.decodeBool),
      shutdown: pulumi.decodeOptionalObjectInput(
        map['shutdown'],
        DomainDestroyShutdown.fromMap,
      ),
    );
  }
}
