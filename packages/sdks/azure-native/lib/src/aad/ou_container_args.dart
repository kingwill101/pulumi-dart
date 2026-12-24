// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aad_ou_container_args_doc}
/// The set of arguments for OuContainer.
/// {@endtemplate}
/// {@macro pulumi_aad_ou_container_args_doc}
class const OuContainerArgs({
  /// The account name
  final pulumi.Input<String?>? accountName,

  /// The name of the domain service.
  required final pulumi.Input<String> domainServiceName,

  /// The name of the OuContainer.
  final pulumi.Input<String?>? ouContainerName,

  /// The account password
  final pulumi.Input<String?>? password,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The account spn
  final pulumi.Input<String?>? spn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'domainServiceName': domainServiceName,
      'ouContainerName': ?ouContainerName,
      'password': ?password,
      'resourceGroupName': resourceGroupName,
      'spn': ?spn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      domainServiceName: pulumi.decodeInput(
        map['domainServiceName'],
        pulumi.decodeString,
      ),
      ouContainerName: pulumi.decodeOptionalInput(
        map['ouContainerName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spn: pulumi.decodeOptionalInput(map['spn'], pulumi.decodeString),
    );
  }
}
