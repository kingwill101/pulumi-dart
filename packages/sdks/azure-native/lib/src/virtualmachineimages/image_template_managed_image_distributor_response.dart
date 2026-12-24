// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Distribute as a Managed Disk Image.
class const ImageTemplateManagedImageDistributorResponse({
  /// Tags that will be applied to the artifact once it has been created/updated by the distributor.
  final pulumi.Input<Map<String, String>?>? artifactTags,

  /// Resource Id of the Managed Disk Image
  required final pulumi.Input<String> imageId,

  /// Azure location for the image, should match if image already exists
  required final pulumi.Input<String> location,

  /// The name to be used for the associated RunOutput.
  required final pulumi.Input<String> runOutputName,

  /// Type of distribution.
  /// Expected value is 'ManagedImage'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactTags': ?artifactTags,
      'imageId': imageId,
      'location': location,
      'runOutputName': runOutputName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactTags: pulumi.decodeOptionalInput(
        map['artifactTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      runOutputName: pulumi.decodeInput(
        map['runOutputName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
