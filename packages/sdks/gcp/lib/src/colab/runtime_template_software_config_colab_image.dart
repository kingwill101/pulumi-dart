// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeTemplateSoftwareConfigColabImage({
  /// The release name of the NotebookRuntime Colab image, e.g. "py310". If not specified, detault to the latest release.
  final pulumi.Input<String?>? releaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'releaseName': ?releaseName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      releaseName: pulumi.decodeOptionalInput(
        map['releaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
