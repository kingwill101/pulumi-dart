// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_version_set_api_version_set_args_doc}
/// The set of arguments for ApiVersionSet.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_version_set_api_version_set_args_doc}
class const ApiVersionSetArgs({
  /// The name of the API Management Service in which the API Version Set should exist. May only contain alphanumeric characters and dashes up to 50 characters in length. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The description of API Version Set.
  final pulumi.Input<String?>? description,

  /// The display name of this API Version Set.
  required final pulumi.Input<String> displayName,

  /// The name of the API Version Set. May only contain alphanumeric characters and dashes up to 80 characters in length. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the parent API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Header which should be read from Inbound Requests which defines the API Version.
  ///
  /// &gt; **Note:** This must be specified when `versioningScheme` is set to `Header`.
  final pulumi.Input<String?>? versionHeaderName,

  /// The name of the Query String which should be read from Inbound Requests which defines the API Version.
  ///
  /// &gt; **Note:** This must be specified when `versioningScheme` is set to `Query`.
  final pulumi.Input<String?>? versionQueryName,

  /// Specifies where in an Inbound HTTP Request that the API Version should be read from. Possible values are `Header`, `Query` and `Segment`.
  required final pulumi.Input<String> versioningScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'description': ?description,
      'displayName': displayName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versioningScheme': versioningScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      versionHeaderName: pulumi.decodeOptionalInput(
        map['versionHeaderName'],
        pulumi.decodeString,
      ),
      versionQueryName: pulumi.decodeOptionalInput(
        map['versionQueryName'],
        pulumi.decodeString,
      ),
      versioningScheme: pulumi.decodeInput(
        map['versioningScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
