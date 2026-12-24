// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_configuration_response.dart';
import 'cache_node_drive_configuration_response.dart';
import 'proxy_url_configuration_response.dart';

/// Model representing cache node for connected cache resource
class const AdditionalCacheNodePropertiesResponse({
  /// Cache node resource aggregated status code.
  required final pulumi.Input<int> aggregatedStatusCode,

  /// Cache node resource aggregated status details.
  required final pulumi.Input<String> aggregatedStatusDetails,

  /// Cache node resource aggregated status text.
  required final pulumi.Input<String> aggregatedStatusText,

  /// Auto update version that is the applied to update on mcc cache node
  required final pulumi.Input<String> autoUpdateAppliedVersion,

  /// Auto update last applied date time of mcc install
  required final pulumi.Input<String> autoUpdateLastAppliedDateTime,

  /// Auto Update status details from the backend after applying the new version details
  required final pulumi.Input<String> autoUpdateLastAppliedDetails,

  /// Last applied auto update state for mcc install of auto update cycle
  required final pulumi.Input<String> autoUpdateLastAppliedState,

  /// Auto update last triggered date time of mcc install
  required final pulumi.Input<String> autoUpdateLastTriggeredDateTime,

  /// Auto update last applied date time of mcc install
  required final pulumi.Input<String> autoUpdateNextAvailableDateTime,

  /// Auto update version that is the Next available version to update on mcc cache node
  required final pulumi.Input<String> autoUpdateNextAvailableVersion,

  /// Auto update or fast update version
  final pulumi.Input<String?>? autoUpdateVersion,

  /// Cache node resource Bgp configuration.
  final pulumi.Input<BgpConfigurationResponse?>? bgpConfiguration,

  /// issues list to return the issues as part of the additional cache node properties
  final pulumi.Input<List<String>?>? cacheNodePropertiesDetailsIssuesList,

  /// Cache node resource state as integer.
  required final pulumi.Input<int> cacheNodeState,

  /// Cache node resource detailed state text.
  required final pulumi.Input<String> cacheNodeStateDetailedText,

  /// Cache node resource short state text.
  required final pulumi.Input<String> cacheNodeStateShortText,

  /// Cache node resource drive configurations.
  final pulumi.Input<List<CacheNodeDriveConfigurationResponse>?>?
  driveConfiguration,

  /// Cache node resource flag indicating if cache node has been physically installed or provisioned on their physical lab.
  required final pulumi.Input<bool> isProvisioned,

  /// Cache node resource requires a proxy
  final pulumi.Input<String?>? isProxyRequired,

  /// Optional property #1 of Mcc response object
  final pulumi.Input<String?>? optionalProperty1,

  /// Optional property #2 of Mcc response object
  final pulumi.Input<String?>? optionalProperty2,

  /// Optional property #3 of Mcc response object
  final pulumi.Input<String?>? optionalProperty3,

  /// Optional property #4 of Mcc response object
  final pulumi.Input<String?>? optionalProperty4,

  /// Optional property #5 of Mcc response object
  final pulumi.Input<String?>? optionalProperty5,

  /// Operating system of the cache node
  final pulumi.Input<String?>? osType,

  /// Cache node resource Mcc product version.
  required final pulumi.Input<String> productVersion,

  /// Cache node resource Mcc proxy Url
  final pulumi.Input<String?>? proxyUrl,

  /// proxyUrl configuration of the cache node
  final pulumi.Input<ProxyUrlConfigurationResponse?>? proxyUrlConfiguration,

  /// Update Cycle Type
  final pulumi.Input<String?>? updateCycleType,

  /// Update related information details
  final pulumi.Input<String?>? updateInfoDetails,

  /// customer requested date time for mcc install of update cycle
  final pulumi.Input<String?>? updateRequestedDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregatedStatusCode': aggregatedStatusCode,
      'aggregatedStatusDetails': aggregatedStatusDetails,
      'aggregatedStatusText': aggregatedStatusText,
      'autoUpdateAppliedVersion': autoUpdateAppliedVersion,
      'autoUpdateLastAppliedDateTime': autoUpdateLastAppliedDateTime,
      'autoUpdateLastAppliedDetails': autoUpdateLastAppliedDetails,
      'autoUpdateLastAppliedState': autoUpdateLastAppliedState,
      'autoUpdateLastTriggeredDateTime': autoUpdateLastTriggeredDateTime,
      'autoUpdateNextAvailableDateTime': autoUpdateNextAvailableDateTime,
      'autoUpdateNextAvailableVersion': autoUpdateNextAvailableVersion,
      'autoUpdateVersion': ?autoUpdateVersion,
      'bgpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BgpConfigurationResponse,
            Map<String, dynamic>
          >(bgpConfiguration, (value) => value.toMap()),
      'cacheNodePropertiesDetailsIssuesList':
          ?cacheNodePropertiesDetailsIssuesList,
      'cacheNodeState': cacheNodeState,
      'cacheNodeStateDetailedText': cacheNodeStateDetailedText,
      'cacheNodeStateShortText': cacheNodeStateShortText,
      'driveConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            List<CacheNodeDriveConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            driveConfiguration,
            (value) =>
                pulumi.Input.encodeList<
                  CacheNodeDriveConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isProvisioned': isProvisioned,
      'isProxyRequired': ?isProxyRequired,
      'optionalProperty1': ?optionalProperty1,
      'optionalProperty2': ?optionalProperty2,
      'optionalProperty3': ?optionalProperty3,
      'optionalProperty4': ?optionalProperty4,
      'optionalProperty5': ?optionalProperty5,
      'osType': ?osType,
      'productVersion': productVersion,
      'proxyUrl': ?proxyUrl,
      'proxyUrlConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProxyUrlConfigurationResponse,
            Map<String, dynamic>
          >(proxyUrlConfiguration, (value) => value.toMap()),
      'updateCycleType': ?updateCycleType,
      'updateInfoDetails': ?updateInfoDetails,
      'updateRequestedDateTime': ?updateRequestedDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregatedStatusCode: pulumi.decodeInput(
        map['aggregatedStatusCode'],
        pulumi.decodeInt,
      ),
      aggregatedStatusDetails: pulumi.decodeInput(
        map['aggregatedStatusDetails'],
        pulumi.decodeString,
      ),
      aggregatedStatusText: pulumi.decodeInput(
        map['aggregatedStatusText'],
        pulumi.decodeString,
      ),
      autoUpdateAppliedVersion: pulumi.decodeInput(
        map['autoUpdateAppliedVersion'],
        pulumi.decodeString,
      ),
      autoUpdateLastAppliedDateTime: pulumi.decodeInput(
        map['autoUpdateLastAppliedDateTime'],
        pulumi.decodeString,
      ),
      autoUpdateLastAppliedDetails: pulumi.decodeInput(
        map['autoUpdateLastAppliedDetails'],
        pulumi.decodeString,
      ),
      autoUpdateLastAppliedState: pulumi.decodeInput(
        map['autoUpdateLastAppliedState'],
        pulumi.decodeString,
      ),
      autoUpdateLastTriggeredDateTime: pulumi.decodeInput(
        map['autoUpdateLastTriggeredDateTime'],
        pulumi.decodeString,
      ),
      autoUpdateNextAvailableDateTime: pulumi.decodeInput(
        map['autoUpdateNextAvailableDateTime'],
        pulumi.decodeString,
      ),
      autoUpdateNextAvailableVersion: pulumi.decodeInput(
        map['autoUpdateNextAvailableVersion'],
        pulumi.decodeString,
      ),
      autoUpdateVersion: pulumi.decodeOptionalInput(
        map['autoUpdateVersion'],
        pulumi.decodeString,
      ),
      bgpConfiguration: pulumi.decodeOptionalObjectInput(
        map['bgpConfiguration'],
        BgpConfigurationResponse.fromMap,
      ),
      cacheNodePropertiesDetailsIssuesList: pulumi.decodeOptionalInput(
        map['cacheNodePropertiesDetailsIssuesList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cacheNodeState: pulumi.decodeInput(
        map['cacheNodeState'],
        pulumi.decodeInt,
      ),
      cacheNodeStateDetailedText: pulumi.decodeInput(
        map['cacheNodeStateDetailedText'],
        pulumi.decodeString,
      ),
      cacheNodeStateShortText: pulumi.decodeInput(
        map['cacheNodeStateShortText'],
        pulumi.decodeString,
      ),
      driveConfiguration: pulumi.decodeOptionalInput(
        map['driveConfiguration'],
        (value) => pulumi.decodeObjectList(
          value,
          CacheNodeDriveConfigurationResponse.fromMap,
        ),
      ),
      isProvisioned: pulumi.decodeInput(
        map['isProvisioned'],
        pulumi.decodeBool,
      ),
      isProxyRequired: pulumi.decodeOptionalInput(
        map['isProxyRequired'],
        pulumi.decodeString,
      ),
      optionalProperty1: pulumi.decodeOptionalInput(
        map['optionalProperty1'],
        pulumi.decodeString,
      ),
      optionalProperty2: pulumi.decodeOptionalInput(
        map['optionalProperty2'],
        pulumi.decodeString,
      ),
      optionalProperty3: pulumi.decodeOptionalInput(
        map['optionalProperty3'],
        pulumi.decodeString,
      ),
      optionalProperty4: pulumi.decodeOptionalInput(
        map['optionalProperty4'],
        pulumi.decodeString,
      ),
      optionalProperty5: pulumi.decodeOptionalInput(
        map['optionalProperty5'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      productVersion: pulumi.decodeInput(
        map['productVersion'],
        pulumi.decodeString,
      ),
      proxyUrl: pulumi.decodeOptionalInput(
        map['proxyUrl'],
        pulumi.decodeString,
      ),
      proxyUrlConfiguration: pulumi.decodeOptionalObjectInput(
        map['proxyUrlConfiguration'],
        ProxyUrlConfigurationResponse.fromMap,
      ),
      updateCycleType: pulumi.decodeOptionalInput(
        map['updateCycleType'],
        pulumi.decodeString,
      ),
      updateInfoDetails: pulumi.decodeOptionalInput(
        map['updateInfoDetails'],
        pulumi.decodeString,
      ),
      updateRequestedDateTime: pulumi.decodeOptionalInput(
        map['updateRequestedDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
