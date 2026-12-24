// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessSecurityConfigIamFederationOptions({
  /// Group attribute for this IAM federation integration. At least one of `groupAttribute` or `userAttribute` must be specified.
  final pulumi.Input<String?>? groupAttribute,

  /// User attribute for this IAM federation integration. At least one of `groupAttribute` or `userAttribute` must be specified.
  final pulumi.Input<String?>? userAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupAttribute': ?groupAttribute,
      'userAttribute': ?userAttribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupAttribute: pulumi.decodeOptionalInput(
        map['groupAttribute'],
        pulumi.decodeString,
      ),
      userAttribute: pulumi.decodeOptionalInput(
        map['userAttribute'],
        pulumi.decodeString,
      ),
    );
  }
}
