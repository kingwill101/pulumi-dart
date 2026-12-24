// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options to configure rule type SinglePackageChange. The rule is used to alter the sql code for a package entities. The rule filter field can refer to one entity. The rule scope can be: Package
class const SinglePackageChangeResponse({
  /// Optional. Sql code for package body
  required final pulumi.Input<String> packageBody,

  /// Optional. Sql code for package description
  required final pulumi.Input<String> packageDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packageBody': packageBody,
      'packageDescription': packageDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packageBody: pulumi.decodeInput(map['packageBody'], pulumi.decodeString),
      packageDescription: pulumi.decodeInput(
        map['packageDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
