// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API source configuration for Azure API Management.
class const AzureApiManagementSourceResponse({
  /// The resource ID of the managed identity that has access to the API Management instance.
  final pulumi.Input<String?>? msiResourceId,

  /// API Management service resource ID.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'msiResourceId': ?msiResourceId,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      msiResourceId: pulumi.decodeOptionalInput(
        map['msiResourceId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
