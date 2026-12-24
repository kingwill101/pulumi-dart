// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyDdosProtectionConfigResponseComputeBeta({
  required final pulumi.Input<String> ddosProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ddosProtection': ddosProtection};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosProtection: pulumi.decodeInput(
        map['ddosProtection'],
        pulumi.decodeString,
      ),
    );
  }
}
