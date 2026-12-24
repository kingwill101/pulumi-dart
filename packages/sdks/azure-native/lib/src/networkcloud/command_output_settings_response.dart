// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_selector_response.dart';

class const CommandOutputSettingsResponse({
  /// The selection of the managed identity to use with this storage account container. The identity type must be either system assigned or user assigned.
  final pulumi.Input<IdentitySelectorResponse?>? associatedIdentity,

  /// The URL of the storage account container that is to be used by the specified identities.
  final pulumi.Input<String?>? containerUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySelectorResponse,
            Map<String, dynamic>
          >(associatedIdentity, (value) => value.toMap()),
      'containerUrl': ?containerUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedIdentity: pulumi.decodeOptionalObjectInput(
        map['associatedIdentity'],
        IdentitySelectorResponse.fromMap,
      ),
      containerUrl: pulumi.decodeOptionalInput(
        map['containerUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
