// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_list_domain_shared_access_keys_args_doc}
/// Arguments for listDomainSharedAccessKeys.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_list_domain_shared_access_keys_args_doc}
class const ListDomainSharedAccessKeysArgs({
  /// Name of the domain.
  required final pulumi.Input<String> domainName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
