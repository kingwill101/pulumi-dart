// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_client_application_args_doc}
/// The set of arguments for ClientApplication.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_client_application_args_doc}
class const ClientApplicationArgs({
  /// Client Application identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? clientApplicationId,

  /// Client application description.
  final pulumi.Input<String?>? description,

  /// Client application name.
  required final pulumi.Input<String> displayName,

  /// A resource identifier for the user who owns the application.
  required final pulumi.Input<String> ownerId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientApplicationId': ?clientApplicationId,
      'description': ?description,
      'displayName': displayName,
      'ownerId': ownerId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientApplicationId: pulumi.decodeOptionalInput(
        map['clientApplicationId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
