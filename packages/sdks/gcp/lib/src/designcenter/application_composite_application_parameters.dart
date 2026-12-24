// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationCompositeApplicationParameters({
  /// A map from a component URI to the service account that deploys the
  /// component. Keys use the format
  /// `projects/{project}/locations/{location}/spaces/{space}/applicationTemplates/{application_template}/components/{component}`
  /// and values use the format
  /// `projects/{project}/serviceAccounts/{email_address}`.
  final pulumi.Input<Map<String, String>?>? serviceAccountMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAccountMap': ?serviceAccountMap};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccountMap: pulumi.decodeOptionalInput(
        map['serviceAccountMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
