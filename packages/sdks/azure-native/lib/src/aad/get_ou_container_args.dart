// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aad_get_ou_container_args_doc}
/// Arguments for getOuContainer.
/// {@endtemplate}
/// {@macro pulumi_aad_get_ou_container_args_doc}
class const GetOuContainerArgs({
  /// The name of the domain service.
  required final pulumi.Input<String> domainServiceName,

  /// The name of the OuContainer.
  required final pulumi.Input<String> ouContainerName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainServiceName': domainServiceName,
      'ouContainerName': ouContainerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainServiceName: pulumi.decodeInput(
        map['domainServiceName'],
        pulumi.decodeString,
      ),
      ouContainerName: pulumi.decodeInput(
        map['ouContainerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
