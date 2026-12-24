// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StaticWebAppBasicAuth({
  /// The Environment types to use the Basic Auth for access. Possible values include `AllEnvironments` and `StagingEnvironments`.
  required final pulumi.Input<String> environments,

  /// The password for the basic authentication access.
  required final pulumi.Input<String> password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environments': environments,
      'password': password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environments: pulumi.decodeInput(
        map['environments'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
    );
  }
}
