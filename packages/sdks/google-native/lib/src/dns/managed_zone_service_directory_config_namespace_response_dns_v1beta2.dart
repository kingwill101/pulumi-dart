// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneServiceDirectoryConfigNamespaceResponseDnsV1beta2({
  /// The time that the namespace backing this zone was deleted; an empty string if it still exists. This is in RFC3339 text format. Output only.
  required final pulumi.Input<String> deletionTime,
  required final pulumi.Input<String> kind,

  /// The fully qualified URL of the namespace associated with the zone. Format must be https://servicedirectory.googleapis.com/v1/projects/{project}/locations/{location}/namespaces/{namespace}
  required final pulumi.Input<String> namespaceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionTime': deletionTime,
      'kind': kind,
      'namespaceUrl': namespaceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionTime: pulumi.decodeInput(
        map['deletionTime'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      namespaceUrl: pulumi.decodeInput(
        map['namespaceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
