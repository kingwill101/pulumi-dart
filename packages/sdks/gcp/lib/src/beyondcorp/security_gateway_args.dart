// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_hub.dart';
import 'security_gateway_proxy_protocol_config.dart';
import 'security_gateway_service_discovery.dart';

/// {@template pulumi_beyondcorp_security_gateway_security_gateway_args_doc}
/// The set of arguments for SecurityGateway.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_security_gateway_security_gateway_args_doc}
class const SecurityGatewayArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. An arbitrary user-provided name for the SecurityGateway.
  /// Cannot exceed 64 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. Map of Hubs that represents regional data path deployment with GCP region
  /// as a key.
  /// Structure is documented below.
  final pulumi.Input<List<SecurityGatewayHub>?>? hubs,

  /// (Optional, Deprecated)
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122. Must be omitted or set to `global`.
  ///
  /// &gt; **Warning:** `location` is deprecated and will be removed in a future major release.
  final pulumi.Input<String?>? location,

  /// Settings related to Cloud Logging.
  final pulumi.Input<Map<String, dynamic>?>? logging,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Shared proxy configuration for all apps.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayProxyProtocolConfig?>? proxyProtocolConfig,

  /// Optional. User-settable SecurityGateway resource ID.
  /// * Must start with a letter.
  /// * Must contain between 4-63 characters from `/a-z-/`.
  /// * Must end with a number or letter.
  required final pulumi.Input<String> securityGatewayId,

  /// Settings related to the Service Discovery.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayServiceDiscovery?>? serviceDiscovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'hubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityGatewayHub>,
            List<Map<String, dynamic>>
          >(
            hubs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityGatewayHub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'logging': ?logging,
      'project': ?project,
      'proxyProtocolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayProxyProtocolConfig,
            Map<String, dynamic>
          >(proxyProtocolConfig, (value) => value.toMap()),
      'securityGatewayId': securityGatewayId,
      'serviceDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayServiceDiscovery,
            Map<String, dynamic>
          >(serviceDiscovery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hubs: pulumi.decodeOptionalInput(
        map['hubs'],
        (value) => pulumi.decodeObjectList(value, SecurityGatewayHub.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeOptionalInput(
        map['logging'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxyProtocolConfig: pulumi.decodeOptionalObjectInput(
        map['proxyProtocolConfig'],
        SecurityGatewayProxyProtocolConfig.fromMap,
      ),
      securityGatewayId: pulumi.decodeInput(
        map['securityGatewayId'],
        pulumi.decodeString,
      ),
      serviceDiscovery: pulumi.decodeOptionalObjectInput(
        map['serviceDiscovery'],
        SecurityGatewayServiceDiscovery.fromMap,
      ),
    );
  }
}
