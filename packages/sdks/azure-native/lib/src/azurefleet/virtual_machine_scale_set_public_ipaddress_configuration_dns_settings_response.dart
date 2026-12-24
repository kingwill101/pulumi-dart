// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a virtual machines scale sets network configuration's DNS settings.
class const VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettingsResponse({
  /// The Domain name label.The concatenation of the domain name label and vm index
  /// will be the domain name labels of the PublicIPAddress resources that will be
  /// created
  required final pulumi.Input<String> domainNameLabel,

  /// The Domain name label scope.The concatenation of the hashed domain name label
  /// that generated according to the policy from domain name label scope and vm
  /// index will be the domain name labels of the PublicIPAddress resources that will
  /// be created
  final pulumi.Input<String?>? domainNameLabelScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': domainNameLabel,
      'domainNameLabelScope': ?domainNameLabelScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      domainNameLabelScope: pulumi.decodeOptionalInput(
        map['domainNameLabelScope'],
        pulumi.decodeString,
      ),
    );
  }
}
