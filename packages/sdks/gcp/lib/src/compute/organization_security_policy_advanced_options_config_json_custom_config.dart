// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationSecurityPolicyAdvancedOptionsConfigJsonCustomConfig({
  /// A list of content types to be parsed as JSON.
  required final pulumi.Input<List<String>> contentTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contentTypes': contentTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentTypes: pulumi.decodeInput(
        map['contentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
