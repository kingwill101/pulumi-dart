// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeGeo({
  /// The country code that should be matched.
  required final pulumi.Input<String> countryCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'countryCode': countryCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
    );
  }
}
