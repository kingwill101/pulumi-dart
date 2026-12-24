// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecNetworksAdvanced({
  /// The network aliases of the container in the specific network.
  final pulumi.Input<List<String>?>? aliases,

  /// An array of driver options for the network, e.g. `opts1=value`
  final pulumi.Input<List<String>?>? driverOpts,

  /// The id of the docker network to use. Please use `docker_network.id`. Using the name attribute of the docker network will lead to constant replacements.
  final pulumi.Input<String?>? id,

  /// Deprecated attribute. The name/id of the docker network. Conflicts with `id` attribute.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?aliases,
      'driverOpts': ?driverOpts,
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      driverOpts: pulumi.decodeOptionalInput(
        map['driverOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
