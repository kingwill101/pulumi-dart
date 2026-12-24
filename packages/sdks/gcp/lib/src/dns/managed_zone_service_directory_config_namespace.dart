// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneServiceDirectoryConfigNamespace({
  /// The fully qualified or partial URL of the service directory namespace that should be
  /// associated with the zone. This should be formatted like
  /// `https://servicedirectory.googleapis.com/v1/projects/{project}/locations/{location}/namespaces/{namespace_id}`
  /// or simply `projects/{project}/locations/{location}/namespaces/{namespace_id}`
  /// Ignored for `public` visibility zones.
  required final pulumi.Input<String> namespaceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaceUrl': namespaceUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceUrl: pulumi.decodeInput(
        map['namespaceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
