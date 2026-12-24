// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_configuration.dart';
import 'cache_node_drive_configuration.dart';
import 'proxy_url_configuration.dart';

/// Model representing cache node for connected cache resource
class const AdditionalCacheNodeProperties({
  /// Auto update or fast update version
  final pulumi.Input<String?>? autoUpdateVersion,

  /// Cache node resource Bgp configuration.
  final pulumi.Input<BgpConfiguration?>? bgpConfiguration,

  /// issues list to return the issues as part of the additional cache node properties
  final pulumi.Input<List<String>?>? cacheNodePropertiesDetailsIssuesList,

  /// Cache node resource drive configurations.
  final pulumi.Input<List<CacheNodeDriveConfiguration>?>? driveConfiguration,

  /// Cache node resource requires a proxy
  final pulumi.Input<dynamic>? isProxyRequired,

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
  final pulumi.Input<dynamic>? osType,

  /// Cache node resource Mcc proxy Url
  final pulumi.Input<String?>? proxyUrl,

  /// proxyUrl configuration of the cache node
  final pulumi.Input<ProxyUrlConfiguration?>? proxyUrlConfiguration,

  /// Update Cycle Type
  final pulumi.Input<dynamic>? updateCycleType,

  /// Update related information details
  final pulumi.Input<String?>? updateInfoDetails,

  /// customer requested date time for mcc install of update cycle
  final pulumi.Input<String?>? updateRequestedDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpdateVersion': ?autoUpdateVersion,
      'bgpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BgpConfiguration,
            Map<String, dynamic>
          >(bgpConfiguration, (value) => value.toMap()),
      'cacheNodePropertiesDetailsIssuesList':
          ?cacheNodePropertiesDetailsIssuesList,
      'driveConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            List<CacheNodeDriveConfiguration>,
            List<Map<String, dynamic>>
          >(
            driveConfiguration,
            (value) =>
                pulumi.Input.encodeList<
                  CacheNodeDriveConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isProxyRequired': ?isProxyRequired,
      'optionalProperty1': ?optionalProperty1,
      'optionalProperty2': ?optionalProperty2,
      'optionalProperty3': ?optionalProperty3,
      'optionalProperty4': ?optionalProperty4,
      'optionalProperty5': ?optionalProperty5,
      'osType': ?osType,
      'proxyUrl': ?proxyUrl,
      'proxyUrlConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProxyUrlConfiguration,
            Map<String, dynamic>
          >(proxyUrlConfiguration, (value) => value.toMap()),
      'updateCycleType': ?updateCycleType,
      'updateInfoDetails': ?updateInfoDetails,
      'updateRequestedDateTime': ?updateRequestedDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpdateVersion: pulumi.decodeOptionalInput(
        map['autoUpdateVersion'],
        pulumi.decodeString,
      ),
      bgpConfiguration: pulumi.decodeOptionalObjectInput(
        map['bgpConfiguration'],
        BgpConfiguration.fromMap,
      ),
      cacheNodePropertiesDetailsIssuesList: pulumi.decodeOptionalInput(
        map['cacheNodePropertiesDetailsIssuesList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      driveConfiguration: pulumi.decodeOptionalInput(
        map['driveConfiguration'],
        (value) =>
            pulumi.decodeObjectList(value, CacheNodeDriveConfiguration.fromMap),
      ),
      isProxyRequired: pulumi.decodeOptionalInput(
        map['isProxyRequired'],
        (value) => value,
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
      osType: pulumi.decodeOptionalInput(map['osType'], (value) => value),
      proxyUrl: pulumi.decodeOptionalInput(
        map['proxyUrl'],
        pulumi.decodeString,
      ),
      proxyUrlConfiguration: pulumi.decodeOptionalObjectInput(
        map['proxyUrlConfiguration'],
        ProxyUrlConfiguration.fromMap,
      ),
      updateCycleType: pulumi.decodeOptionalInput(
        map['updateCycleType'],
        (value) => value,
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
