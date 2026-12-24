// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IpAccessSettingsIpRule({
  /// Description of the IP rule.
  final pulumi.Input<String?>? description,

  /// IP range of the IP rule.
  required final pulumi.Input<String> ipRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'ipRange': ipRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
    );
  }
}
