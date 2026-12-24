// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary({
  /// Configures the manner in which the template library is installed on the cluster. Possible values: ["INSTALLATION_UNSPECIFIED", "NOT_INSTALLED", "ALL"]
  required final pulumi.Input<String> installation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'installation': installation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installation: pulumi.decodeInput(
        map['installation'],
        pulumi.decodeString,
      ),
    );
  }
}
