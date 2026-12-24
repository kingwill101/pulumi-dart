// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'light_house_authorization.dart';

/// The third party provider authorization.
class const ProviderHubMetadataThirdPartyProviderAuthorization({
  /// The authorizations.
  final pulumi.Input<List<LightHouseAuthorization>?>? authorizations,

  /// The managed by tenant id.
  final pulumi.Input<String?>? managedByTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LightHouseAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  LightHouseAuthorization,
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
        (value) =>
            pulumi.decodeObjectList(value, LightHouseAuthorization.fromMap),
      ),
      managedByTenantId: pulumi.decodeOptionalInput(
        map['managedByTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
