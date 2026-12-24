// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SAS token information.
class const SasTokenInformationResponse({
  /// The access token for the associated Azure Storage Container.
  required final pulumi.Input<String> accessToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessToken': accessToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeInput(map['accessToken'], pulumi.decodeString),
    );
  }
}
