// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStaticWebAppBasicAuth({
  /// The Environment types which are configured to use Basic Auth access.
  required final pulumi.Input<String> environments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'environments': environments};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environments: pulumi.decodeInput(
        map['environments'],
        pulumi.decodeString,
      ),
    );
  }
}
