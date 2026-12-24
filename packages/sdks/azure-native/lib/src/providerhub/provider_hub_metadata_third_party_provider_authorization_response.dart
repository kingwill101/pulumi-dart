// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'light_house_authorization_response.dart';

/// The third party provider authorization.
class const ProviderHubMetadataThirdPartyProviderAuthorizationResponse({
  /// The authorizations.
  final pulumi.Input<List<LightHouseAuthorizationResponse>?>? authorizations,

  /// The managed by tenant id.
  final pulumi.Input<String?>? managedByTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LightHouseAuthorizationResponse>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  LightHouseAuthorizationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedByTenantId': ?managedByTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          LightHouseAuthorizationResponse.fromMap,
        ),
      ),
      managedByTenantId: pulumi.decodeOptionalInput(
        map['managedByTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
