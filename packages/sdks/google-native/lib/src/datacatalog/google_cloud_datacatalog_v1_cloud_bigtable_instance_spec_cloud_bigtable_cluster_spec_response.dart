// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Spec that applies to clusters of an Instance of Cloud Bigtable.
class const GoogleCloudDatacatalogV1CloudBigtableInstanceSpecCloudBigtableClusterSpecResponse({
  /// Name of the cluster.
  required final pulumi.Input<String> displayName,

  /// A link back to the parent resource, in this case Instance.
  required final pulumi.Input<String> linkedResource,

  /// Location of the cluster, typically a Cloud zone.
  required final pulumi.Input<String> location,

  /// Type of the resource. For a cluster this would be "CLUSTER".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'linkedResource': linkedResource,
      'location': location,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      linkedResource: pulumi.decodeInput(
        map['linkedResource'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
