// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_policy_fragment_args_doc}
/// The set of arguments for PolicyFragment.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_policy_fragment_args_doc}
class PolicyFragmentArgs {
  /// Policy fragment description.
  final pulumi.Input<String?>? description;

  /// Format of the policy fragment content.
  final pulumi.Input<dynamic>? format;

  /// A resource identifier.
  final pulumi.Input<String?>? id;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The name of the API Management service.
  final pulumi.Input<String> serviceName;

  /// Contents of the policy fragment.
  final pulumi.Input<String> value;

  /// Creates a new [PolicyFragmentArgs].
  /// [description] Policy fragment description.
  /// [format] Format of the policy fragment content.
  /// [id] A resource identifier.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [serviceName] The name of the API Management service.
  /// [value] Contents of the policy fragment.
  new({
    this.description,
    pulumi.Input<dynamic>? format,
    this.id,
    required this.resourceGroupName,
    required this.serviceName,
    required this.value,
  }) : format = format ?? pulumi.Input.fromValue('xml');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'format': ?format,
      'id': ?id,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
