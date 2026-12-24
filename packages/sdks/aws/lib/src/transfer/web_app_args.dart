// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_app_endpoint_details.dart';
import 'web_app_identity_provider_details.dart';
import 'web_app_web_app_unit.dart';

/// {@template pulumi_transfer_web_app_web_app_args_doc}
/// The set of arguments for WebApp.
/// {@endtemplate}
/// {@macro pulumi_transfer_web_app_web_app_args_doc}
class const WebAppArgs({
  /// URL provided to interact with the Transfer Family web app. If `endpoint_details.vpc` block is specified, `accessEndpoint` must not be provided.
  final pulumi.Input<String?>? accessEndpoint,

  /// Block for the endpoint configuration for the web app. If not specified, the web app will be created with a public endpoint. See `endpointDetails` Block below.
  final pulumi.Input<WebAppEndpointDetails?>? endpointDetails,

  /// Block for details of the identity provider to use with the web app. See `identityProviderDetails` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<WebAppIdentityProviderDetails>
  identityProviderDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value pairs that can be used to group and search for web apps.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of endpoint policy for the web app. Valid values are: `STANDARD`(default) or `FIPS`.
  final pulumi.Input<String?>? webAppEndpointPolicy,

  /// Block for number of concurrent connections or the user sessions on the web app. See `webAppUnits` Block below.
  final pulumi.Input<List<WebAppWebAppUnit>?>? webAppUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoint': ?accessEndpoint,
      'endpointDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WebAppEndpointDetails,
            Map<String, dynamic>
          >(endpointDetails, (value) => value.toMap()),
      'identityProviderDetails':
          pulumi.Input.mapInputValue<
            WebAppIdentityProviderDetails,
            Map<String, dynamic>
          >(identityProviderDetails, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'webAppEndpointPolicy': ?webAppEndpointPolicy,
      'webAppUnits':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAppWebAppUnit>,
            List<Map<String, dynamic>>
          >(
            webAppUnits,
            (value) =>
                pulumi.Input.encodeList<WebAppWebAppUnit, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoint: pulumi.decodeOptionalInput(
        map['accessEndpoint'],
        pulumi.decodeString,
      ),
      endpointDetails: pulumi.decodeOptionalObjectInput(
        map['endpointDetails'],
        WebAppEndpointDetails.fromMap,
      ),
      identityProviderDetails: pulumi.decodeObjectInput(
        map['identityProviderDetails'],
        WebAppIdentityProviderDetails.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webAppEndpointPolicy: pulumi.decodeOptionalInput(
        map['webAppEndpointPolicy'],
        pulumi.decodeString,
      ),
      webAppUnits: pulumi.decodeOptionalInput(
        map['webAppUnits'],
        (value) => pulumi.decodeObjectList(value, WebAppWebAppUnit.fromMap),
      ),
    );
  }
}
