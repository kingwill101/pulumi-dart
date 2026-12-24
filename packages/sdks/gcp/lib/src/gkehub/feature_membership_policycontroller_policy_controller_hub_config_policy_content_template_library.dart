// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureMembershipPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary({
  /// Configures the manner in which the template library is installed on the cluster. Must be one of `ALL`, `NOT_INSTALLED` or `INSTALLATION_UNSPECIFIED`. Defaults to `ALL`.
  final pulumi.Input<String?>? installation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'installation': ?installation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installation: pulumi.decodeOptionalInput(
        map['installation'],
        pulumi.decodeString,
      ),
    );
  }
}
