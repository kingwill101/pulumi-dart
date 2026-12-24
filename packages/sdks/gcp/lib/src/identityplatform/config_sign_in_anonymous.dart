// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigSignInAnonymous({
  /// Whether anonymous user auth is enabled for the project or not.
  ///
  /// &lt;a name="nestedSignInHashConfig"&gt;&lt;/a&gt;The `hashConfig` block contains:
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
