// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageImageScanningConfigurationEcrConfiguration({
  /// Set of tags for Image Builder to apply to the output container image that that Amazon Inspector scans.
  final pulumi.Input<List<String>?>? containerTags,

  /// The name of the container repository that Amazon Inspector scans to identify findings for your container images.
  final pulumi.Input<String?>? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerTags': ?containerTags,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerTags: pulumi.decodeOptionalInput(
        map['containerTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
