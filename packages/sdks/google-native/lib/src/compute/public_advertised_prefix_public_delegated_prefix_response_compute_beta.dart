// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a CIDR range which can be used to assign addresses.
class const PublicAdvertisedPrefixPublicDelegatedPrefixResponseComputeBeta({
  /// The IP address range of the public delegated prefix
  required final pulumi.Input<String> ipRange,

  /// The name of the public delegated prefix
  required final pulumi.Input<String> name,

  /// The project number of the public delegated prefix
  required final pulumi.Input<String> project,

  /// The region of the public delegated prefix if it is regional. If absent, the prefix is global.
  required final pulumi.Input<String> region,

  /// The status of the public delegated prefix. Possible values are: INITIALIZING: The public delegated prefix is being initialized and addresses cannot be created yet. ANNOUNCED: The public delegated prefix is active.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipRange': ipRange,
      'name': name,
      'project': project,
      'region': region,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
