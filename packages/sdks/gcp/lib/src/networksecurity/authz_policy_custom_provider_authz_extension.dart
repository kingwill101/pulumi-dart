// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyCustomProviderAuthzExtension({
  /// A list of references to authorization extensions that will be invoked for requests matching this policy. Limited to 1 custom provider.
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resources': resources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
