// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProductPolicy resources.
class const ProductPolicyState({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// The ID of the API Management Product within the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? productId,

  /// The name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The XML Content for this Policy.
  final pulumi.Input<String?>? xmlContent,

  /// A link to a Policy XML Document, which must be publicly available.
  final pulumi.Input<String?>? xmlLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'productId': ?productId,
      'resourceGroupName': ?resourceGroupName,
      'xmlContent': ?xmlContent,
      'xmlLink': ?xmlLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      xmlContent: pulumi.decodeOptionalInput(
        map['xmlContent'],
        pulumi.decodeString,
      ),
      xmlLink: pulumi.decodeOptionalInput(map['xmlLink'], pulumi.decodeString),
    );
  }
}
