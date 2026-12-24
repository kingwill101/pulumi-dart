// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworksNetwork({
  required final pulumi.Input<bool> deleteProtection,

  /// Indicates if the routes from this network should be exposed to the vSwitch connection. The exposing only takes effect if a vSwitch connection is active.
  required final pulumi.Input<bool> exposeRoutesToVswitch,
  required final pulumi.Input<int> id,
  required final pulumi.Input<String> ipRange,
  required final pulumi.Input<Map<String, String>> labels,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': deleteProtection,
      'exposeRoutesToVswitch': exposeRoutesToVswitch,
      'id': id,
      'ipRange': ipRange,
      'labels': labels,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      exposeRoutesToVswitch: pulumi.decodeInput(
        map['exposeRoutesToVswitch'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
