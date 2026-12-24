// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customproviders_get_custom_resource_provider_args_doc}
/// Arguments for getCustomResourceProvider.
/// {@endtemplate}
/// {@macro pulumi_customproviders_get_custom_resource_provider_args_doc}
class const GetCustomResourceProviderArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource provider.
  required final pulumi.Input<String> resourceProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceProviderName': resourceProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceProviderName: pulumi.decodeInput(
        map['resourceProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
