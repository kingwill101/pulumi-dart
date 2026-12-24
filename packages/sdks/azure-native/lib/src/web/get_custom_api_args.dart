// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_custom_api_args_doc}
/// Arguments for getCustomApi.
/// {@endtemplate}
/// {@macro pulumi_web_get_custom_api_args_doc}
class const GetCustomApiArgs({
  /// API name
  required final pulumi.Input<String> apiName,

  /// The resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': apiName,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
