// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recommendationsservice_get_modeling_args_doc}
/// Arguments for getModeling.
/// {@endtemplate}
/// {@macro pulumi_recommendationsservice_get_modeling_args_doc}
class const GetModelingArgs({
  /// The name of the RecommendationsService Account resource.
  required final pulumi.Input<String> accountName,

  /// The name of the Modeling resource.
  required final pulumi.Input<String> modelingName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'modelingName': modelingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      modelingName: pulumi.decodeInput(
        map['modelingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
