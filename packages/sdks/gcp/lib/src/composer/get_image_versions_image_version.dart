// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageVersionsImageVersion({
  /// The string identifier of the image version, in the form: "composer-x.y.z-airflow-a.b.c"
  required final pulumi.Input<String> imageVersionId,

  /// Supported python versions for this image version
  required final pulumi.Input<List<String>> supportedPythonVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageVersionId': imageVersionId,
      'supportedPythonVersions': supportedPythonVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageVersionId: pulumi.decodeInput(
        map['imageVersionId'],
        pulumi.decodeString,
      ),
      supportedPythonVersions: pulumi.decodeInput(
        map['supportedPythonVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
