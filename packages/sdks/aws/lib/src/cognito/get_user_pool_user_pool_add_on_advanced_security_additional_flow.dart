// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolUserPoolAddOnAdvancedSecurityAdditionalFlow({
  /// Mode of threat protection operation in custom authentication.
  required final pulumi.Input<String> customAuthMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customAuthMode': customAuthMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAuthMode: pulumi.decodeInput(
        map['customAuthMode'],
        pulumi.decodeString,
      ),
    );
  }
}
