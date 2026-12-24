// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceVolumeConfigurationManagedEbsVolumeTagSpecification({
  /// Whether to propagate the tags from the task definition to the Amazon EBS volume.
  final pulumi.Input<String?>? propagateTags,

  /// Type of volume resource. Valid values, `volume`.
  required final pulumi.Input<String> resourceType,

  /// Tags applied to this Amazon EBS volume. `AmazonECSCreated` and `AmazonECSManaged` are reserved tags that can't be used.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propagateTags': ?propagateTags,
      'resourceType': resourceType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propagateTags: pulumi.decodeOptionalInput(
        map['propagateTags'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
