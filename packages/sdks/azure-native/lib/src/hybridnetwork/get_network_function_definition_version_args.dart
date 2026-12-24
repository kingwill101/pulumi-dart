// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_network_function_definition_version_args_doc}
/// Arguments for getNetworkFunctionDefinitionVersion.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_network_function_definition_version_args_doc}
class const GetNetworkFunctionDefinitionVersionArgs({
  /// The name of the network function definition group.
  required final pulumi.Input<String> networkFunctionDefinitionGroupName,

  /// The name of the network function definition version. The name should conform to the SemVer 2.0.0 specification: https://semver.org/spec/v2.0.0.html.
  required final pulumi.Input<String> networkFunctionDefinitionVersionName,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionDefinitionGroupName': networkFunctionDefinitionGroupName,
      'networkFunctionDefinitionVersionName':
          networkFunctionDefinitionVersionName,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFunctionDefinitionGroupName: pulumi.decodeInput(
        map['networkFunctionDefinitionGroupName'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionVersionName: pulumi.decodeInput(
        map['networkFunctionDefinitionVersionName'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
