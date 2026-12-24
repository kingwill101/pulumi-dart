// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTemplateSpecContainerPort({
  /// Port number the container listens on. This must be a valid port number (between 1 and 65535). Defaults to "8080".
  final pulumi.Input<int?>? containerPort,

  /// If specified, used to specify which protocol to use. Allowed values are "http1" (HTTP/1) and "h2c" (HTTP/2 end-to-end). Defaults to "http1".
  final pulumi.Input<String?>? name,

  /// Protocol for port. Must be "TCP". Defaults to "TCP".
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPort': ?containerPort,
      'name': ?name,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
