// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDlsPrefixBindingsResult({
  /// The CIDR that is bound.
  required final pulumi.Input<String> cidr,

  /// The ID of the binding.
  required final pulumi.Input<String> id,

  /// The ID of the parent prefix.
  required final pulumi.Input<String> prefixId,

  /// The region key used for the binding.
  required final pulumi.Input<String> regionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'id': id,
      'prefixId': prefixId,
      'regionKey': regionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      prefixId: pulumi.decodeInput(map['prefixId'], pulumi.decodeString),
      regionKey: pulumi.decodeInput(map['regionKey'], pulumi.decodeString),
    );
  }
}
