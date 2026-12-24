// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_api_portal_sso.dart';

/// Input properties used for looking up and filtering SpringCloudApiPortal resources.
class const SpringCloudApiPortalState({
  /// Specifies whether the API try-out feature is enabled. When enabled, users can try out the API by sending requests and viewing responses in API portal.
  final pulumi.Input<bool?>? apiTryOutEnabled,

  /// Specifies a list of Spring Cloud Gateway.
  final pulumi.Input<List<String>?>? gatewayIds,

  /// is only https is allowed?
  final pulumi.Input<bool?>? httpsOnlyEnabled,

  /// Specifies the required instance count of the Spring Cloud API Portal. Possible Values are between `1` and `500`. Defaults to `1` if not specified.
  final pulumi.Input<int?>? instanceCount,

  /// The name which should be used for this Spring Cloud API Portal. Changing this forces a new Spring Cloud API Portal to be created. The only possible value is `default`.
  final pulumi.Input<String?>? name,

  /// Is the public network access enabled?
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud API Portal to be created.
  final pulumi.Input<String?>? springCloudServiceId,

  /// A `sso` block as defined below.
  final pulumi.Input<SpringCloudApiPortalSso?>? sso,

  /// TODO.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiTryOutEnabled': ?apiTryOutEnabled,
      'gatewayIds': ?gatewayIds,
      'httpsOnlyEnabled': ?httpsOnlyEnabled,
      'instanceCount': ?instanceCount,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'springCloudServiceId': ?springCloudServiceId,
      'sso':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudApiPortalSso,
            Map<String, dynamic>
          >(sso, (value) => value.toMap()),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiTryOutEnabled: pulumi.decodeOptionalInput(
        map['apiTryOutEnabled'],
        pulumi.decodeBool,
      ),
      gatewayIds: pulumi.decodeOptionalInput(
        map['gatewayIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpsOnlyEnabled: pulumi.decodeOptionalInput(
        map['httpsOnlyEnabled'],
        pulumi.decodeBool,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      springCloudServiceId: pulumi.decodeOptionalInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
      sso: pulumi.decodeOptionalObjectInput(
        map['sso'],
        SpringCloudApiPortalSso.fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
