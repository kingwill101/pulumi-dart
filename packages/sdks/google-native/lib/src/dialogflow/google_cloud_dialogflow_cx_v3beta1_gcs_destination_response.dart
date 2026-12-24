// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Google Cloud Storage location for a Dialogflow operation that writes or exports objects (e.g. exported agent or transcripts) outside of Dialogflow.
class const GoogleCloudDialogflowCxV3beta1GcsDestinationResponse({
  /// The Google Cloud Storage URI for the exported objects. A URI is of the form: `gs://bucket/object-name-or-prefix` Whether a full object name, or just a prefix, its usage depends on the Dialogflow operation.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(uri: pulumi.decodeInput(map['uri'], pulumi.decodeString));
  }
}
