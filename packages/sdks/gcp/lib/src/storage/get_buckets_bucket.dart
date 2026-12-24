// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketsBucket({
  /// User-provided bucket labels, in key/value pairs.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of the bucket.
  required final pulumi.Input<String> location,

  /// The name of the bucket.
  required final pulumi.Input<String> name,

  /// A url reference to the bucket.
  required final pulumi.Input<String> selfLink,

  /// The [StorageClass](https://cloud.google.com/storage/docs/storage-classes) of the bucket.
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': labels,
      'location': location,
      'name': name,
      'selfLink': selfLink,
      'storageClass': storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
