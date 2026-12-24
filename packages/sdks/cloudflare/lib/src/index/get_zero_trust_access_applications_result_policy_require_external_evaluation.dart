// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyRequireExternalEvaluation({
  /// The API endpoint containing your business logic.
  required final pulumi.Input<String> evaluateUrl,

  /// The API endpoint containing the key that Access uses to verify that the response came from your API.
  required final pulumi.Input<String> keysUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'evaluateUrl': evaluateUrl, 'keysUrl': keysUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluateUrl: pulumi.decodeInput(map['evaluateUrl'], pulumi.decodeString),
      keysUrl: pulumi.decodeInput(map['keysUrl'], pulumi.decodeString),
    );
  }
}
