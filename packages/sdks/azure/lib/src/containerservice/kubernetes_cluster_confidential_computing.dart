// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterConfidentialComputing({
  /// Should the SGX quote helper be enabled?
  required final pulumi.Input<bool> sgxQuoteHelperEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sgxQuoteHelperEnabled': sgxQuoteHelperEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sgxQuoteHelperEnabled: pulumi.decodeInput(
        map['sgxQuoteHelperEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
