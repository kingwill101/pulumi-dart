// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DlsPrefixBinding resources.
class const DlsPrefixBindingState({
  /// Identifier of a Cloudflare account.
  final pulumi.Input<String?>? accountId,

  /// IP prefix in CIDR notation to bind.
  final pulumi.Input<String?>? cidr,

  /// The ID of the parent IP prefix that contains the CIDR.
  final pulumi.Input<String?>? prefixId,

  /// Region key from managed regions (e.g., "us", "eu").
  final pulumi.Input<String?>? regionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'cidr': ?cidr,
      'prefixId': ?prefixId,
      'regionKey': ?regionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      prefixId: pulumi.decodeOptionalInput(
        map['prefixId'],
        pulumi.decodeString,
      ),
      regionKey: pulumi.decodeOptionalInput(
        map['regionKey'],
        pulumi.decodeString,
      ),
    );
  }
}
