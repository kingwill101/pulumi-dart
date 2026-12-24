// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_response.dart';
import 'eligible_authorization_response.dart';

/// The properties of the registration definition associated with the registration assignment.
class const RegistrationAssignmentPropertiesResponseProperties({
  /// The collection of authorization objects describing the access Azure Active Directory principals in the managedBy tenant will receive on the delegated resource in the managed tenant.
  final pulumi.Input<List<AuthorizationResponse>?>? authorizations,

  /// The description of the registration definition.
  final pulumi.Input<String?>? description,

  /// The collection of eligible authorization objects describing the just-in-time access Azure Active Directory principals in the managedBy tenant will receive on the delegated resource in the managed tenant.
  final pulumi.Input<List<EligibleAuthorizationResponse>?>?
  eligibleAuthorizations,

  /// The identifier of the managedBy tenant.
  final pulumi.Input<String?>? managedByTenantId,

  /// The name of the managedBy tenant.
  final pulumi.Input<String?>? managedByTenantName,

  /// The identifier of the managed tenant.
  final pulumi.Input<String?>? manageeTenantId,

  /// The name of the managed tenant.
  final pulumi.Input<String?>? manageeTenantName,

  /// The current provisioning state of the registration definition.
  final pulumi.Input<String?>? provisioningState,

  /// The name of the registration definition.
  final pulumi.Input<String?>? registrationDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizationResponse>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'eligibleAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EligibleAuthorizationResponse>,
            List<Map<String, dynamic>>
          >(
            eligibleAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  EligibleAuthorizationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedByTenantId': ?managedByTenantId,
      'managedByTenantName': ?managedByTenantName,
      'manageeTenantId': ?manageeTenantId,
      'manageeTenantName': ?manageeTenantName,
      'provisioningState': ?provisioningState,
      'registrationDefinitionName': ?registrationDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) =>
            pulumi.decodeObjectList(value, AuthorizationResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eligibleAuthorizations: pulumi.decodeOptionalInput(
        map['eligibleAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          EligibleAuthorizationResponse.fromMap,
        ),
      ),
      managedByTenantId: pulumi.decodeOptionalInput(
        map['managedByTenantId'],
        pulumi.decodeString,
      ),
      managedByTenantName: pulumi.decodeOptionalInput(
        map['managedByTenantName'],
        pulumi.decodeString,
      ),
      manageeTenantId: pulumi.decodeOptionalInput(
        map['manageeTenantId'],
        pulumi.decodeString,
      ),
      manageeTenantName: pulumi.decodeOptionalInput(
        map['manageeTenantName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registrationDefinitionName: pulumi.decodeOptionalInput(
        map['registrationDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
