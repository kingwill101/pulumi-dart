// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The name object for a server.
class const ServerNameItemResponse({
  /// The fully qualified domain name of a server.
  required final pulumi.Input<String> fullyQualifiedDomainName,

  /// The name of a server.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyQualifiedDomainName': fullyQualifiedDomainName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyQualifiedDomainName: pulumi.decodeInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
