// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_get_endpoint_response.dart';
import 'application_get_https_endpoint_response.dart';
import 'compute_profile_response.dart';
import 'errors_response.dart';
import 'private_link_configuration_response.dart';
import 'runtime_script_action_response.dart';

/// The HDInsight cluster application GET response.
class const ApplicationPropertiesResponse({
  /// The application state.
  required final pulumi.Input<String> applicationState,

  /// The application type.
  final pulumi.Input<String?>? applicationType,

  /// The list of roles in the cluster.
  final pulumi.Input<ComputeProfileResponse?>? computeProfile,

  /// The application create date time.
  required final pulumi.Input<String> createdDate,

  /// The list of errors.
  final pulumi.Input<List<ErrorsResponse>?>? errors,

  /// The list of application HTTPS endpoints.
  final pulumi.Input<List<ApplicationGetHttpsEndpointResponse>?>?
  httpsEndpoints,

  /// The list of install script actions.
  final pulumi.Input<List<RuntimeScriptActionResponse>?>? installScriptActions,

  /// The marketplace identifier.
  required final pulumi.Input<String> marketplaceIdentifier,

  /// The private link configurations.
  final pulumi.Input<List<PrivateLinkConfigurationResponse>?>?
  privateLinkConfigurations,

  /// The provisioning state of the application.
  required final pulumi.Input<String> provisioningState,

  /// The list of application SSH endpoints.
  final pulumi.Input<List<ApplicationGetEndpointResponse>?>? sshEndpoints,

  /// The list of uninstall script actions.
  final pulumi.Input<List<RuntimeScriptActionResponse>?>?
  uninstallScriptActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationState': applicationState,
      'applicationType': ?applicationType,
      'computeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeProfileResponse,
            Map<String, dynamic>
          >(computeProfile, (value) => value.toMap()),
      'createdDate': createdDate,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorsResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<ErrorsResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'httpsEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGetHttpsEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            httpsEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGetHttpsEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'installScriptActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuntimeScriptActionResponse>,
            List<Map<String, dynamic>>
          >(
            installScriptActions,
            (value) =>
                pulumi.Input.encodeList<
                  RuntimeScriptActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'marketplaceIdentifier': marketplaceIdentifier,
      'privateLinkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            privateLinkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'sshEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGetEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            sshEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGetEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uninstallScriptActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuntimeScriptActionResponse>,
            List<Map<String, dynamic>>
          >(
            uninstallScriptActions,
            (value) =>
                pulumi.Input.encodeList<
                  RuntimeScriptActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationState: pulumi.decodeInput(
        map['applicationState'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      computeProfile: pulumi.decodeOptionalObjectInput(
        map['computeProfile'],
        ComputeProfileResponse.fromMap,
      ),
      createdDate: pulumi.decodeInput(map['createdDate'], pulumi.decodeString),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ErrorsResponse.fromMap),
      ),
      httpsEndpoints: pulumi.decodeOptionalInput(
        map['httpsEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGetHttpsEndpointResponse.fromMap,
        ),
      ),
      installScriptActions: pulumi.decodeOptionalInput(
        map['installScriptActions'],
        (value) =>
            pulumi.decodeObjectList(value, RuntimeScriptActionResponse.fromMap),
      ),
      marketplaceIdentifier: pulumi.decodeInput(
        map['marketplaceIdentifier'],
        pulumi.decodeString,
      ),
      privateLinkConfigurations: pulumi.decodeOptionalInput(
        map['privateLinkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkConfigurationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sshEndpoints: pulumi.decodeOptionalInput(
        map['sshEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGetEndpointResponse.fromMap,
        ),
      ),
      uninstallScriptActions: pulumi.decodeOptionalInput(
        map['uninstallScriptActions'],
        (value) =>
            pulumi.decodeObjectList(value, RuntimeScriptActionResponse.fromMap),
      ),
    );
  }
}
