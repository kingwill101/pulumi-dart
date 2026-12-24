// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceAccessSpec holds the access control configuration to be enforced on the resources, for example, Cloud Storage bucket, BigQuery dataset, BigQuery table.
class const GoogleCloudDataplexV1ResourceAccessSpecResponse({
  /// Optional. The set of principals to be granted owner role on the resource.
  required final pulumi.Input<List<String>> owners,

  /// Optional. The format of strings follows the pattern followed by IAM in the bindings. user:{email}, serviceAccount:{email} group:{email}. The set of principals to be granted reader role on the resource.
  required final pulumi.Input<List<String>> readers,

  /// Optional. The set of principals to be granted writer role on the resource.
  required final pulumi.Input<List<String>> writers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'owners': owners,
      'readers': readers,
      'writers': writers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      owners: pulumi.decodeInput(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readers: pulumi.decodeInput(
        map['readers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      writers: pulumi.decodeInput(
        map['writers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
