// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CodeSigningConfigAllowedPublishers({
  /// Set of ARNs for each of the signing profiles. A signing profile defines a trusted user who can sign a code package. Maximum of 20 signing profiles.
  required final pulumi.Input<List<String>> signingProfileVersionArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signingProfileVersionArns': signingProfileVersionArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signingProfileVersionArns: pulumi.decodeInput(
        map['signingProfileVersionArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
