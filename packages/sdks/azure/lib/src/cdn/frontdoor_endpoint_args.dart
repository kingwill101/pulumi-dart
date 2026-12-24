// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_frontdoor_endpoint_frontdoor_endpoint_args_doc}
/// The set of arguments for FrontdoorEndpoint.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_endpoint_frontdoor_endpoint_args_doc}
class const FrontdoorEndpointArgs({
  /// The ID of the Front Door Profile within which this Front Door Endpoint should exist. Changing this forces a new Front Door Endpoint to be created.
  required final pulumi.Input<String> cdnFrontdoorProfileId,

  /// Specifies if this Front Door Endpoint is enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name which should be used for this Front Door Endpoint. Changing this forces a new Front Door Endpoint to be created.
  final pulumi.Input<String?>? name,

  /// Specifies a mapping of tags which should be assigned to the Front Door Endpoint.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': cdnFrontdoorProfileId,
      'enabled': ?enabled,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
