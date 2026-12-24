// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointDependencyResponse({
  /// The domain name of the dependency.
  required final pulumi.Input<String> domainName,

  /// The port of this endpoint.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domainName': domainName, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
