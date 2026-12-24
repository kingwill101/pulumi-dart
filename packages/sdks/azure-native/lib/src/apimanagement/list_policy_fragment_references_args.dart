// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_policy_fragment_references_args_doc}
/// Arguments for listPolicyFragmentReferences.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_policy_fragment_references_args_doc}
class const ListPolicyFragmentReferencesArgs({
  /// A resource identifier.
  required final pulumi.Input<String> id,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Number of records to skip.
  final pulumi.Input<int?>? skip,

  /// Number of records to return.
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'skip': ?skip,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeInt),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
