// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeCommonName({
  /// The common name to match.
  required final pulumi.Input<String> commonName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'commonName': commonName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
    );
  }
}
