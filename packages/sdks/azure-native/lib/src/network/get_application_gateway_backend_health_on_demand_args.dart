// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_probe_health_response_match.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_get_application_gateway_backend_health_on_demand_args_doc}
/// Arguments for getApplicationGatewayBackendHealthOnDemand.
/// {@endtemplate}
/// {@macro pulumi_network_get_application_gateway_backend_health_on_demand_args_doc}
class const GetApplicationGatewayBackendHealthOnDemandArgs({
  /// The name of the application gateway.
  required final pulumi.Input<String> applicationGatewayName,

  /// Reference to backend pool of application gateway to which probe request will be sent.
  final pulumi.Input<SubResource?>? backendAddressPool,

  /// Reference to backend http setting of application gateway to be used for test probe.
  final pulumi.Input<SubResource?>? backendHttpSettings,

  /// Expands BackendAddressPool and BackendHttpSettings referenced in backend health.
  final pulumi.Input<String?>? expand,

  /// Host name to send the probe to.
  final pulumi.Input<String?>? host,

  /// Criterion for classifying a healthy probe response.
  final pulumi.Input<ApplicationGatewayProbeHealthResponseMatch?>? match,

  /// Relative path of probe. Valid path starts from '/'. Probe is sent to &lt;Protocol&gt;://&lt;host&gt;:&lt;port&gt;&lt;path&gt;.
  final pulumi.Input<String?>? path,

  /// Whether the host header should be picked from the backend http settings. Default value is false.
  final pulumi.Input<bool?>? pickHostNameFromBackendHttpSettings,

  /// The protocol used for the probe.
  final pulumi.Input<dynamic>? protocol,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The probe timeout in seconds. Probe marked as failed if valid response is not received with this timeout period. Acceptable values are from 1 second to 86400 seconds.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayName': applicationGatewayName,
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'backendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendHttpSettings, (value) => value.toMap()),
      'expand': ?expand,
      'host': ?host,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayProbeHealthResponseMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'path': ?path,
      'pickHostNameFromBackendHttpSettings':
          ?pickHostNameFromBackendHttpSettings,
      'protocol': ?protocol,
      'resourceGroupName': resourceGroupName,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayName: pulumi.decodeInput(
        map['applicationGatewayName'],
        pulumi.decodeString,
      ),
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResource.fromMap,
      ),
      backendHttpSettings: pulumi.decodeOptionalObjectInput(
        map['backendHttpSettings'],
        SubResource.fromMap,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        ApplicationGatewayProbeHealthResponseMatch.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendHttpSettings: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendHttpSettings'],
        pulumi.decodeBool,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
