// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_app_endpoint_details.dart';
import 'web_app_identity_provider_details.dart';
import 'web_app_web_app_unit.dart';

/// Input properties used for looking up and filtering WebApp resources.
class const WebAppState({
  /// URL provided to interact with the Transfer Family web app. If `endpoint_details.vpc` block is specified, `accessEndpoint` must not be provided.
  final pulumi.Input<String?>? accessEndpoint,

  /// ARN of the Web App.
  final pulumi.Input<String?>? arn,

  /// Block for the endpoint configuration for the web app. If not specified, the web app will be created with a public endpoint. See `endpointDetails` Block below.
  final pulumi.Input<WebAppEndpointDetails?>? endpointDetails,

  /// Block for details of the identity provider to use with the web app. See `identityProviderDetails` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<WebAppIdentityProviderDetails?>? identityProviderDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value pairs that can be used to group and search for web apps.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of endpoint policy for the web app. Valid values are: `STANDARD`(default) or `FIPS`.
  final pulumi.Input<String?>? webAppEndpointPolicy,

  /// ID of the Web App resource.
  final pulumi.Input<String?>? webAppId,

  /// Block for number of concurrent connections or the user sessions on the web app. See `webAppUnits` Block below.
  final pulumi.Input<List<WebAppWebAppUnit>?>? webAppUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoint': ?accessEndpoint,
      'arn': ?arn,
      'endpointDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WebAppEndpointDetails,
            Map<String, dynamic>
          >(endpointDetails, (value) => value.toMap()),
      'identityProviderDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WebAppIdentityProviderDetails,
            Map<String, dynamic>
          >(identityProviderDetails, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'webAppEndpointPolicy': ?webAppEndpointPolicy,
      'webAppId': ?webAppId,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      endpointDetails: pulumi.decodeOptionalObjectInput(
        map['endpointDetails'],
        WebAppEndpointDetails.fromMap,
      ),
      identityProviderDetails: pulumi.decodeOptionalObjectInput(
        map['identityProviderDetails'],
        WebAppIdentityProviderDetails.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webAppEndpointPolicy: pulumi.decodeOptionalInput(
        map['webAppEndpointPolicy'],
        pulumi.decodeString,
      ),
      webAppId: pulumi.decodeOptionalInput(
        map['webAppId'],
        pulumi.decodeString,
      ),
      webAppUnits: pulumi.decodeOptionalInput(
        map['webAppUnits'],
        (value) => pulumi.decodeObjectList(value, WebAppWebAppUnit.fromMap),
      ),
    );
  }
}
