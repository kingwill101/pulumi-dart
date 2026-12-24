// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_subscription_get_alias_args_doc}
/// Arguments for getAlias.
/// {@endtemplate}
/// {@macro pulumi_subscription_get_alias_args_doc}
class const GetAliasArgs({
  /// AliasName is the name for the subscription creation request. Note that this is not the same as subscription name and this doesn’t have any other lifecycle need beyond the request for subscription creation.
  required final pulumi.Input<String> aliasName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aliasName': aliasName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasName: pulumi.decodeInput(map['aliasName'], pulumi.decodeString),
    );
  }
}
