// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserDefinedFunctionResourceUri({
  /// Type of the resource. can be one of `JAR`, `FILE`, and `ARCHIVE`.
  required final pulumi.Input<String> resourceType,

  /// URI for accessing the resource.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceType': resourceType, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
