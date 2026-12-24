// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_policy_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_policy_policy_args_doc}
class const PolicyArgs({
  /// The ID of the API Management service. Changing this forces a new API Management service Policy to be created.
  required final pulumi.Input<String> apiManagementId,

  /// The XML Content for this Policy as a string. To integrate frontend and backend services in Azure API Management, utilize the [`set-backend-service`](https://learn.microsoft.com/azure/api-management/set-backend-service-policy) policy, specifying the `base-url` value. Typically, this value corresponds to the `url` property defined in the `Backend` resource configuration.
  final pulumi.Input<String?>? xmlContent,

  /// A link to a Policy XML Document, which must be publicly available.
  final pulumi.Input<String?>? xmlLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'xmlContent': ?xmlContent,
      'xmlLink': ?xmlLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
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
