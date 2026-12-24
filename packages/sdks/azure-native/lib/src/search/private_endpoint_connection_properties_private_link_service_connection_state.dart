// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_status.dart';

/// Describes the current state of an existing Azure Private Link service connection to the private endpoint.
class PrivateEndpointConnectionPropertiesPrivateLinkServiceConnectionState {
  /// A description of any extra actions that may be required.
  final pulumi.Input<String?>? actionsRequired;

  /// The description for the private link service connection state.
  final pulumi.Input<String?>? description;

  /// Status of the the private link service connection. Valid values are Pending, Approved, Rejected, or Disconnected.
  final pulumi.Input<PrivateLinkServiceConnectionStatus?>? status;

  /// Creates a new [PrivateEndpointConnectionPropertiesPrivateLinkServiceConnectionState].
  /// [actionsRequired] A description of any extra actions that may be required.
  /// [description] The description for the private link service connection state.
  /// [status] Status of the the private link service connection. Valid values are Pending, Approved, Rejected, or Disconnected.
  new({pulumi.Input<String?>? actionsRequired, this.description, this.status})
    : actionsRequired = actionsRequired ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': ?actionsRequired,
      'description': ?description,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionStatus,
            String
          >(status, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsRequired: pulumi.decodeOptionalInput(
        map['actionsRequired'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeEnumOptionalInput(
        map['status'],
        PrivateLinkServiceConnectionStatus.fromValue,
      ),
    );
  }
}
