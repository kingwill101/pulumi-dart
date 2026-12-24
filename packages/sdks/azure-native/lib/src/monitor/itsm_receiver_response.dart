// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Itsm receiver.
class const ItsmReceiverResponse({
  /// Unique identification of ITSM connection among multiple defined in above workspace.
  required final pulumi.Input<String> connectionId,

  /// The name of the Itsm receiver. Names must be unique across all receivers within an action group.
  required final pulumi.Input<String> name,

  /// Region in which workspace resides. Supported values:'centralindia','japaneast','southeastasia','australiasoutheast','uksouth','westcentralus','canadacentral','eastus','westeurope'
  required final pulumi.Input<String> region,

  /// JSON blob for the configurations of the ITSM action. CreateMultipleWorkItems option will be part of this blob as well.
  required final pulumi.Input<String> ticketConfiguration,

  /// OMS LA instance identifier.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': connectionId,
      'name': name,
      'region': region,
      'ticketConfiguration': ticketConfiguration,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      ticketConfiguration: pulumi.decodeInput(
        map['ticketConfiguration'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
