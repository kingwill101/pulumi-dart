// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsQuarantine({
  /// Specify the types of files to sandbox.
  required final pulumi.Input<List<String>> fileTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileTypes': fileTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileTypes: pulumi.decodeInput(
        map['fileTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
