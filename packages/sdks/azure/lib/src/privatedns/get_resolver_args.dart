// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_resolver_get_resolver_args_doc}
/// Arguments for getResolver.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_resolver_get_resolver_args_doc}
class const GetResolverArgs({
  /// Name of the Private DNS Resolver.
  required final pulumi.Input<String> name,

  /// Name of the Resource Group where the Private DNS Resolver exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
