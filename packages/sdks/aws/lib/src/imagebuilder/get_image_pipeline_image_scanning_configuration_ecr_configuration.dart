// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagePipelineImageScanningConfigurationEcrConfiguration({
  /// Tags that are added to the output containers that are scanned
  required final pulumi.Input<List<String>> containerTags,

  /// The name of the container repository that Amazon Inspector scans
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerTags': containerTags,
      'repositoryName': repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerTags: pulumi.decodeInput(
        map['containerTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
