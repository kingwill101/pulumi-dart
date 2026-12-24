// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The registry node that generated the event. Put differently, while the actor initiates the event, the source generates it.
class const SourceResponse({
  /// The IP or hostname and the port of the registry node that generated the event. Generally, this will be resolved by os.Hostname() along with the running port.
  final pulumi.Input<String?>? addr,

  /// The running instance of an application. Changes after each restart.
  final pulumi.Input<String?>? instanceID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addr': ?addr, 'instanceID': ?instanceID};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addr: pulumi.decodeOptionalInput(map['addr'], pulumi.decodeString),
      instanceID: pulumi.decodeOptionalInput(
        map['instanceID'],
        pulumi.decodeString,
      ),
    );
  }
}
