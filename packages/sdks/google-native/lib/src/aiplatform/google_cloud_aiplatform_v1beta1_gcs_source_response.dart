// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Google Cloud Storage location for the input content.
class const GoogleCloudAiplatformV1beta1GcsSourceResponse({
  /// Google Cloud Storage URI(-s) to the input file(s). May contain wildcards. For more information on wildcards, see https://cloud.google.com/storage/docs/gsutil/addlhelp/WildcardNames.
  required final pulumi.Input<List<String>> uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uris': uris};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uris: pulumi.decodeInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
