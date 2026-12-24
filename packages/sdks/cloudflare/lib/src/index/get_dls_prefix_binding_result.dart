// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDlsPrefixBinding.
class const GetDlsPrefixBindingResult({
  /// Identifier of a Cloudflare account.
  final String? accountId,

  /// Unique identifier for the prefix binding.
  final String? bindingId,

  /// The CIDR that is bound.
  final String? cidr,

  /// Unique identifier for the prefix binding.
  final String? id,

  /// The ID of the parent prefix.
  final String? prefixId,

  /// The region key used for the binding.
  final String? regionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bindingId': ?bindingId,
      'cidr': ?cidr,
      'id': ?id,
      'prefixId': ?prefixId,
      'regionKey': ?regionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bindingId: pulumi.decodeOptional(map['bindingId'], pulumi.decodeString),
      cidr: pulumi.decodeOptional(map['cidr'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      prefixId: pulumi.decodeOptional(map['prefixId'], pulumi.decodeString),
      regionKey: pulumi.decodeOptional(map['regionKey'], pulumi.decodeString),
    );
  }
}
