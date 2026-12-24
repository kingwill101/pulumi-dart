// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProductTag resources.
class const ProductTagState({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// The name of the API Management product. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementProductId,

  /// The name which should be used for this API Management Tag. Changing this forces a new API Management Tag to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the API Management Service should be exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'apiManagementProductId': ?apiManagementProductId,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiManagementProductId: pulumi.decodeOptionalInput(
        map['apiManagementProductId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
