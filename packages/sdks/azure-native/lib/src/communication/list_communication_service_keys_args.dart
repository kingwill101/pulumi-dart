// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_list_communication_service_keys_args_doc}
/// Arguments for listCommunicationServiceKeys.
/// {@endtemplate}
/// {@macro pulumi_communication_list_communication_service_keys_args_doc}
class const ListCommunicationServiceKeysArgs({
  /// The name of the CommunicationService resource.
  required final pulumi.Input<String> communicationServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationServiceName': communicationServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationServiceName: pulumi.decodeInput(
        map['communicationServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
