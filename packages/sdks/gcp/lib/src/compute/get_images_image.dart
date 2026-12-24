// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImage({
  /// The size of the image tar.gz archive stored in Google Cloud Storage in bytes.
  required final pulumi.Input<int> archiveSizeBytes,

  /// The creation timestamp in RFC3339 text format.
  required final pulumi.Input<String> creationTimestamp,

  /// An optional description of this image.
  required final pulumi.Input<String> description,

  /// The size of the image when restored onto a persistent disk in gigabytes.
  required final pulumi.Input<int> diskSizeGb,

  /// The family name of the image.
  required final pulumi.Input<String> family,
  required final pulumi.Input<int> imageId,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  required final pulumi.Input<Map<String, String>> labels,

  /// The name of the image.
  required final pulumi.Input<String> name,

  /// The URI of the image.
  required final pulumi.Input<String> selfLink,

  /// The URL of the source disk used to create this image.
  required final pulumi.Input<String> sourceDisk,

  /// The ID value of the disk used to create this image.
  required final pulumi.Input<String> sourceDiskId,

  /// The ID value of the image used to create this image.
  required final pulumi.Input<String> sourceImageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveSizeBytes': archiveSizeBytes,
      'creationTimestamp': creationTimestamp,
      'description': description,
      'diskSizeGb': diskSizeGb,
      'family': family,
      'imageId': imageId,
      'labels': labels,
      'name': name,
      'selfLink': selfLink,
      'sourceDisk': sourceDisk,
      'sourceDiskId': sourceDiskId,
      'sourceImageId': sourceImageId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveSizeBytes: pulumi.decodeInput(
        map['archiveSizeBytes'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      sourceDisk: pulumi.decodeInput(map['sourceDisk'], pulumi.decodeString),
      sourceDiskId: pulumi.decodeInput(
        map['sourceDiskId'],
        pulumi.decodeString,
      ),
      sourceImageId: pulumi.decodeInput(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
    );
  }
}
