// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_host.dart';

/// {@template pulumi_cognitiveservices_account_capability_host_args_doc}
/// The set of arguments for AccountCapabilityHost.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_account_capability_host_args_doc}
class const AccountCapabilityHostArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the capability host associated with the Cognitive Services Resource
  final pulumi.Input<String?>? capabilityHostName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<CapabilityHost> capabilityHostProperties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'capabilityHostName': ?capabilityHostName,
      'capabilityHostProperties':
          pulumi.Input.mapInputValue<CapabilityHost, Map<String, dynamic>>(
            capabilityHostProperties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      capabilityHostName: pulumi.decodeOptionalInput(
        map['capabilityHostName'],
        pulumi.decodeString,
      ),
      capabilityHostProperties: pulumi.decodeObjectInput(
        map['capabilityHostProperties'],
        CapabilityHost.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
