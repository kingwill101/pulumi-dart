// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_device_ip_profile_zero_trust_device_ip_profile_args_doc}
/// The set of arguments for ZeroTrustDeviceIpProfile.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_ip_profile_zero_trust_device_ip_profile_args_doc}
class const ZeroTrustDeviceIpProfileArgs({
  required final pulumi.Input<String> accountId,

  /// An optional description of the Device IP profile.
  final pulumi.Input<String?>? description,

  /// Whether the Device IP profile will be applied to matching devices.
  final pulumi.Input<bool?>? enabled,

  /// The wirefilter expression to match registrations. Available values: "identity.name", "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.saml_attributes".
  required final pulumi.Input<String> match,

  /// A user-friendly name for the Device IP profile.
  required final pulumi.Input<String> name,

  /// The precedence of the Device IP profile. Lower values indicate higher precedence. Device IP profile will be evaluated in ascending order of this field.
  required final pulumi.Input<int> precedence,

  /// The ID of the Subnet.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'enabled': ?enabled,
      'match': match,
      'name': name,
      'precedence': precedence,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeInput(map['precedence'], pulumi.decodeInt),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
