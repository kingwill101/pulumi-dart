// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Google Cloud Storage location for the inputs.
class const GoogleCloudDialogflowV2GcsSourcesResponse({
  /// Google Cloud Storage URIs for the inputs. A URI is of the form: `gs://bucket/object-prefix-or-name` Whether a prefix or name is used depends on the use case.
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
