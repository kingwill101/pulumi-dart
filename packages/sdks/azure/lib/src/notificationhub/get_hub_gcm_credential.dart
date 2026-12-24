// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHubGcmCredential({
  /// The API Key associated with the Google Cloud Messaging service.
  required final pulumi.Input<String> apiKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiKey': apiKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString));
  }
}
