// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecDomain({
  /// The name of the component.
  required final pulumi.Input<String> name,

  /// The type of the environment variable, `GENERAL` or `SECRET`.
  required final pulumi.Input<String> type,

  /// Indicates whether the domain includes all sub-domains, in addition to the given domain.
  required final pulumi.Input<bool> wildcard,

  /// If the domain uses DigitalOcean DNS and you would like App Platform to automatically manage it for you, set this to the name of the domain on your account.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'type': type,
      'wildcard': wildcard,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      wildcard: pulumi.decodeInput(map['wildcard'], pulumi.decodeBool),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
