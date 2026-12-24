// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginInstanceActionCurationConfigCustomCuration({
  /// The unique name of the curation resource. This will be the name of the
  /// curation resource in the format:
  /// `projects/{project}/locations/{location}/curations/{curation}`
  required final pulumi.Input<String> curation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'curation': curation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curation: pulumi.decodeInput(map['curation'], pulumi.decodeString),
    );
  }
}
