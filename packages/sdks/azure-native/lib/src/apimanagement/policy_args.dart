// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_policy_args_doc}
class PolicyArgs {
  /// Format of the policyContent.
  final pulumi.Input<dynamic>? format;

  /// The identifier of the Policy.
  final pulumi.Input<String?>? policyId;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The name of the API Management service.
  final pulumi.Input<String> serviceName;

  /// Contents of the Policy as defined by the format.
  final pulumi.Input<String> value;

  /// Creates a new [PolicyArgs].
  /// [format] Format of the policyContent.
  /// [policyId] The identifier of the Policy.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [serviceName] The name of the API Management service.
  /// [value] Contents of the Policy as defined by the format.
  new({
    pulumi.Input<dynamic>? format,
    this.policyId,
    required this.resourceGroupName,
    required this.serviceName,
    required this.value,
  }) : format = format ?? pulumi.Input.fromValue('xml');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': ?format,
      'policyId': ?policyId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
