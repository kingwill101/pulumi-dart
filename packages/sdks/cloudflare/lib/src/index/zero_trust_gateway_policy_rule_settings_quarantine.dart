// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyRuleSettingsQuarantine({
  /// Specify the types of files to sandbox.
  final pulumi.Input<List<String>?>? fileTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileTypes': ?fileTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileTypes: pulumi.decodeOptionalInput(
        map['fileTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
