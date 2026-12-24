// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle({
  required final pulumi.Input<String> bundle,

  /// The set of namespaces to be exempted from the bundle.
  required final pulumi.Input<List<String>> exemptedNamespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundle': bundle,
      'exemptedNamespaces': exemptedNamespaces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundle: pulumi.decodeInput(map['bundle'], pulumi.decodeString),
      exemptedNamespaces: pulumi.decodeInput(
        map['exemptedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
