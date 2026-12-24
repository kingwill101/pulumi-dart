// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';
import 'identity_provider_details_response.dart';
import 'version_details_response.dart';

/// Recovery services provider properties.
class const RecoveryServicesProviderPropertiesResponse({
  /// The scenarios allowed on this provider.
  final pulumi.Input<List<String>?>? allowedScenarios,

  /// The authentication identity details.
  final pulumi.Input<IdentityProviderDetailsResponse?>?
  authenticationIdentityDetails,

  /// The Bios Id.
  final pulumi.Input<String?>? biosId,

  /// A value indicating whether DRA is responsive.
  final pulumi.Input<String?>? connectionStatus,

  /// The data plane authentication identity details.
  final pulumi.Input<IdentityProviderDetailsResponse?>?
  dataPlaneAuthenticationIdentityDetails,

  /// The DRA Id.
  final pulumi.Input<String?>? draIdentifier,

  /// The fabric friendly name.
  final pulumi.Input<String?>? fabricFriendlyName,

  /// Type of the site.
  final pulumi.Input<String?>? fabricType,

  /// Friendly name of the DRA.
  final pulumi.Input<String?>? friendlyName,

  /// The recovery services provider health error details.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrorDetails,

  /// Time when last heartbeat was sent by the DRA.
  final pulumi.Input<String?>? lastHeartBeat,

  /// The machine Id.
  final pulumi.Input<String?>? machineId,

  /// The machine name.
  final pulumi.Input<String?>? machineName,

  /// Number of protected VMs currently managed by the DRA.
  final pulumi.Input<int?>? protectedItemCount,

  /// The provider version.
  final pulumi.Input<String?>? providerVersion,

  /// The provider version details.
  final pulumi.Input<VersionDetailsResponse?>? providerVersionDetails,

  /// Expiry date of the version.
  final pulumi.Input<String?>? providerVersionExpiryDate,

  /// DRA version status.
  final pulumi.Input<String?>? providerVersionState,

  /// The resource access identity details.
  final pulumi.Input<IdentityProviderDetailsResponse?>?
  resourceAccessIdentityDetails,

  /// The fabric provider.
  final pulumi.Input<String?>? serverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedScenarios': ?allowedScenarios,
      'authenticationIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviderDetailsResponse,
            Map<String, dynamic>
          >(authenticationIdentityDetails, (value) => value.toMap()),
      'biosId': ?biosId,
      'connectionStatus': ?connectionStatus,
      'dataPlaneAuthenticationIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviderDetailsResponse,
            Map<String, dynamic>
          >(dataPlaneAuthenticationIdentityDetails, (value) => value.toMap()),
      'draIdentifier': ?draIdentifier,
      'fabricFriendlyName': ?fabricFriendlyName,
      'fabricType': ?fabricType,
      'friendlyName': ?friendlyName,
      'healthErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastHeartBeat': ?lastHeartBeat,
      'machineId': ?machineId,
      'machineName': ?machineName,
      'protectedItemCount': ?protectedItemCount,
      'providerVersion': ?providerVersion,
      'providerVersionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VersionDetailsResponse,
            Map<String, dynamic>
          >(providerVersionDetails, (value) => value.toMap()),
      'providerVersionExpiryDate': ?providerVersionExpiryDate,
      'providerVersionState': ?providerVersionState,
      'resourceAccessIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviderDetailsResponse,
            Map<String, dynamic>
          >(resourceAccessIdentityDetails, (value) => value.toMap()),
      'serverVersion': ?serverVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedScenarios: pulumi.decodeOptionalInput(
        map['allowedScenarios'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['authenticationIdentityDetails'],
        IdentityProviderDetailsResponse.fromMap,
      ),
      biosId: pulumi.decodeOptionalInput(map['biosId'], pulumi.decodeString),
      connectionStatus: pulumi.decodeOptionalInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      dataPlaneAuthenticationIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['dataPlaneAuthenticationIdentityDetails'],
        IdentityProviderDetailsResponse.fromMap,
      ),
      draIdentifier: pulumi.decodeOptionalInput(
        map['draIdentifier'],
        pulumi.decodeString,
      ),
      fabricFriendlyName: pulumi.decodeOptionalInput(
        map['fabricFriendlyName'],
        pulumi.decodeString,
      ),
      fabricType: pulumi.decodeOptionalInput(
        map['fabricType'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthErrorDetails: pulumi.decodeOptionalInput(
        map['healthErrorDetails'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      lastHeartBeat: pulumi.decodeOptionalInput(
        map['lastHeartBeat'],
        pulumi.decodeString,
      ),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeOptionalInput(
        map['machineName'],
        pulumi.decodeString,
      ),
      protectedItemCount: pulumi.decodeOptionalInput(
        map['protectedItemCount'],
        pulumi.decodeInt,
      ),
      providerVersion: pulumi.decodeOptionalInput(
        map['providerVersion'],
        pulumi.decodeString,
      ),
      providerVersionDetails: pulumi.decodeOptionalObjectInput(
        map['providerVersionDetails'],
        VersionDetailsResponse.fromMap,
      ),
      providerVersionExpiryDate: pulumi.decodeOptionalInput(
        map['providerVersionExpiryDate'],
        pulumi.decodeString,
      ),
      providerVersionState: pulumi.decodeOptionalInput(
        map['providerVersionState'],
        pulumi.decodeString,
      ),
      resourceAccessIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['resourceAccessIdentityDetails'],
        IdentityProviderDetailsResponse.fromMap,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
