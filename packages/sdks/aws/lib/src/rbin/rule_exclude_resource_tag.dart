// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleExcludeResourceTag({
  /// Tag key.
  ///
  /// The following argument is optional:
  required final pulumi.Input<String> resourceTagKey,

  /// Tag value.
  final pulumi.Input<String?>? resourceTagValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceTagKey': resourceTagKey,
      'resourceTagValue': ?resourceTagValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceTagKey: pulumi.decodeInput(
        map['resourceTagKey'],
        pulumi.decodeString,
      ),
      resourceTagValue: pulumi.decodeOptionalInput(
        map['resourceTagValue'],
        pulumi.decodeString,
      ),
    );
  }
}
