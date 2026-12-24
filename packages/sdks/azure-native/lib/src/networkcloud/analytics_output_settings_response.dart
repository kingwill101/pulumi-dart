// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_selector_response.dart';

class const AnalyticsOutputSettingsResponse({
  /// The resource ID of the analytics workspace that is to be used by the specified identity.
  final pulumi.Input<String?>? analyticsWorkspaceId,

  /// The selection of the managed identity to use with this analytics workspace. The identity type must be either system assigned or user assigned.
  final pulumi.Input<IdentitySelectorResponse?>? associatedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsWorkspaceId': ?analyticsWorkspaceId,
      'associatedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySelectorResponse,
            Map<String, dynamic>
          >(associatedIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['analyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      associatedIdentity: pulumi.decodeOptionalObjectInput(
        map['associatedIdentity'],
        IdentitySelectorResponse.fromMap,
      ),
    );
  }
}
