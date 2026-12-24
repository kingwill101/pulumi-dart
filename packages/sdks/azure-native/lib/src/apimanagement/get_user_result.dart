// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_contract_properties_response.dart';
import 'user_identity_contract_response.dart';

/// Result data returned by getUser.
class GetUserResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Email address.
  final String? email;

  /// First name.
  final String? firstName;

  /// Collection of groups user is part of.
  final List<GroupContractPropertiesResponse>? groups;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Collection of user identities.
  final List<UserIdentityContractResponse>? identities;

  /// Last name.
  final String? lastName;

  /// The name of the resource
  final String? name;

  /// Optional note about a user set by the administrator.
  final String? note;

  /// Date of user registration. The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  final String? registrationDate;

  /// Account state. Specifies whether the user is active or not. Blocked users are unable to sign into the developer portal or call any APIs of subscribed products. Default state is Active.
  final String? state;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetUserResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [email] Email address.
  /// [firstName] First name.
  /// [groups] Collection of groups user is part of.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identities] Collection of user identities.
  /// [lastName] Last name.
  /// [name] The name of the resource
  /// [note] Optional note about a user set by the administrator.
  /// [registrationDate] Date of user registration. The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  /// [state] Account state. Specifies whether the user is active or not. Blocked users are unable to sign into the developer portal or call any APIs of subscribed products. Default state is Active.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.email,
    this.firstName,
    this.groups,
    this.id,
    this.identities,
    this.lastName,
    this.name,
    this.note,
    this.registrationDate,
    String? state,
    this.type,
  }) : state = state ?? 'active';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'email': ?email,
      'firstName': ?firstName,
      'groups': ?switch (groups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GroupContractPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UserIdentityContractResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lastName': ?lastName,
      'name': ?name,
      'note': ?note,
      'registrationDate': ?registrationDate,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptional(map['firstName'], pulumi.decodeString),
      groups: pulumi.decodeOptional(
        map['groups'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupContractPropertiesResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          UserIdentityContractResponse.fromMap,
        ),
      ),
      lastName: pulumi.decodeOptional(map['lastName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      note: pulumi.decodeOptional(map['note'], pulumi.decodeString),
      registrationDate: pulumi.decodeOptional(
        map['registrationDate'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
