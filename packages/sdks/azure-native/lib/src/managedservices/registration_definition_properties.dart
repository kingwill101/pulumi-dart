// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization.dart';
import 'eligible_authorization.dart';

/// The properties of a registration definition.
class const RegistrationDefinitionProperties({
  /// The collection of authorization objects describing the access Azure Active Directory principals in the managedBy tenant will receive on the delegated resource in the managed tenant.
  required final pulumi.Input<List<Authorization>> authorizations,

  /// The description of the registration definition.
  final pulumi.Input<String?>? description,

  /// The collection of eligible authorization objects describing the just-in-time access Azure Active Directory principals in the managedBy tenant will receive on the delegated resource in the managed tenant.
  final pulumi.Input<List<EligibleAuthorization>?>? eligibleAuthorizations,

  /// The identifier of the managedBy tenant.
  required final pulumi.Input<String> managedByTenantId,

  /// The name of the registration definition.
  final pulumi.Input<String?>? registrationDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          pulumi.Input.mapInputValue<
            List<Authorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<Authorization, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': ?description,
      'eligibleAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EligibleAuthorization>,
            List<Map<String, dynamic>>
          >(
            eligibleAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  EligibleAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedByTenantId': managedByTenantId,
      'registrationDefinitionName': ?registrationDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeInput(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(value, Authorization.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eligibleAuthorizations: pulumi.decodeOptionalInput(
        map['eligibleAuthorizations'],
        (value) =>
            pulumi.decodeObjectList(value, EligibleAuthorization.fromMap),
      ),
      managedByTenantId: pulumi.decodeInput(
        map['managedByTenantId'],
        pulumi.decodeString,
      ),
      registrationDefinitionName: pulumi.decodeOptionalInput(
        map['registrationDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
