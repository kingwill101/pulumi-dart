// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_authorization.dart';

/// Managed by authorization.
class const ResourceProviderAuthorizationManagedByAuthorization({
  final pulumi.Input<List<AdditionalAuthorization>?>? additionalAuthorizations,

  /// Indicates whether the managed by resource role definition ID should be inherited.
  final pulumi.Input<bool?>? allowManagedByInheritance,

  /// The managed by resource role definition ID for the application.
  final pulumi.Input<String?>? managedByResourceRoleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdditionalAuthorization>,
            List<Map<String, dynamic>>
          >(
            additionalAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  AdditionalAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowManagedByInheritance': ?allowManagedByInheritance,
      'managedByResourceRoleDefinitionId': ?managedByResourceRoleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAuthorizations: pulumi.decodeOptionalInput(
        map['additionalAuthorizations'],
        (value) =>
            pulumi.decodeObjectList(value, AdditionalAuthorization.fromMap),
      ),
      allowManagedByInheritance: pulumi.decodeOptionalInput(
        map['allowManagedByInheritance'],
        pulumi.decodeBool,
      ),
      managedByResourceRoleDefinitionId: pulumi.decodeOptionalInput(
        map['managedByResourceRoleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
