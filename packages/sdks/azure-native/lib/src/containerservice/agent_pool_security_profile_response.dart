// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The security settings of an agent pool.
class const AgentPoolSecurityProfileResponse({
  /// Secure Boot is a feature of Trusted Launch which ensures that only signed operating systems and drivers can boot. For more details, see aka.ms/aks/trustedlaunch.  If not specified, the default is false.
  final pulumi.Input<bool?>? enableSecureBoot,

  /// vTPM is a Trusted Launch feature for configuring a dedicated secure vault for keys and measurements held locally on the node. For more details, see aka.ms/aks/trustedlaunch. If not specified, the default is false.
  final pulumi.Input<bool?>? enableVTPM,

  /// SSH access method of an agent pool.
  final pulumi.Input<String?>? sshAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableSecureBoot': ?enableSecureBoot,
      'enableVTPM': ?enableVTPM,
      'sshAccess': ?sshAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSecureBoot: pulumi.decodeOptionalInput(
        map['enableSecureBoot'],
        pulumi.decodeBool,
      ),
      enableVTPM: pulumi.decodeOptionalInput(
        map['enableVTPM'],
        pulumi.decodeBool,
      ),
      sshAccess: pulumi.decodeOptionalInput(
        map['sshAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
