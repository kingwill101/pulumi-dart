// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class EndpointResponse {
  /// Host IP over which the application is exposed from the container
  final pulumi.Input<String?>? hostIp;

  /// Name of the Endpoint
  final pulumi.Input<String?>? name;

  /// Protocol over which communication will happen over this endpoint
  final pulumi.Input<String?>? protocol;

  /// Port over which the application is exposed from container.
  final pulumi.Input<int?>? published;

  /// Application port inside the container.
  final pulumi.Input<int?>? target;

  /// Creates a new [EndpointResponse].
  /// [hostIp] Host IP over which the application is exposed from the container
  /// [name] Name of the Endpoint
  /// [protocol] Protocol over which communication will happen over this endpoint
  /// [published] Port over which the application is exposed from container.
  /// [target] Application port inside the container.
  new({
    this.hostIp,
    this.name,
    pulumi.Input<String?>? protocol,
    this.published,
    this.target,
  }) : protocol = protocol ?? pulumi.Input.fromValue('tcp');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostIp': ?hostIp,
      'name': ?name,
      'protocol': ?protocol,
      'published': ?published,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostIp: pulumi.decodeOptionalInput(map['hostIp'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      published: pulumi.decodeOptionalInput(map['published'], pulumi.decodeInt),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeInt),
    );
  }
}
