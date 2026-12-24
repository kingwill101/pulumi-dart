// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeploymentWebApplicationFirewallStatusAttackSignaturesPackage({
  required final pulumi.Input<String> revisionDatetime,
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revisionDatetime': revisionDatetime,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionDatetime: pulumi.decodeInput(
        map['revisionDatetime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
