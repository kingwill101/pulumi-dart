// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureMembershipPolicycontrollerPolicyControllerHubConfigPolicyContentBundle({
  /// The name of the bundle.
  required final pulumi.Input<String> bundleName,

  /// The set of namespaces to be exempted from the bundle.
  final pulumi.Input<List<String>?>? exemptedNamespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleName': bundleName,
      'exemptedNamespaces': ?exemptedNamespaces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleName: pulumi.decodeInput(map['bundleName'], pulumi.decodeString),
      exemptedNamespaces: pulumi.decodeOptionalInput(
        map['exemptedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
