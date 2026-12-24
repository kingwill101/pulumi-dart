// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentWebApplicationFirewallStatusAttackSignaturesPackage({
  /// The revision date and time of the threat campaigns package.
  final pulumi.Input<String?>? revisionDatetime,

  /// The version of the threat campaigns package.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revisionDatetime': ?revisionDatetime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionDatetime: pulumi.decodeOptionalInput(
        map['revisionDatetime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
