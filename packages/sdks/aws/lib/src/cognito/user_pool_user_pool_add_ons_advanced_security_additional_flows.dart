// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolUserPoolAddOnsAdvancedSecurityAdditionalFlows({
  /// Mode of threat protection operation in custom authentication. Valid values are `AUDIT` or `ENFORCED`. The default value is `AUDIT`.
  final pulumi.Input<String?>? customAuthMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customAuthMode': ?customAuthMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAuthMode: pulumi.decodeOptionalInput(
        map['customAuthMode'],
        pulumi.decodeString,
      ),
    );
  }
}
