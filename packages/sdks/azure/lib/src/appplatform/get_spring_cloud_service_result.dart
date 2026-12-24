// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spring_cloud_service_config_server_git_setting.dart';
import 'get_spring_cloud_service_required_network_traffic_rule.dart';

/// Result data returned by getSpringCloudService.
class const GetSpringCloudServiceResult({
  /// A `configServerGitSetting` block as defined below.
  final List<GetSpringCloudServiceConfigServerGitSetting>?
  configServerGitSettings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location of Spring Cloud Service.
  final String? location,

  /// The name to identify on the Git repository.
  final String? name,

  /// A list of the outbound Public IP Addresses used by this Spring Cloud Service.
  final List<String>? outboundPublicIpAddresses,

  /// A list of `requiredNetworkTrafficRules` blocks as defined below.
  final List<GetSpringCloudServiceRequiredNetworkTrafficRule>?
  requiredNetworkTrafficRules,
  final String? resourceGroupName,

  /// A mapping of tags assigned to Spring Cloud Service.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configServerGitSettings': ?switch (configServerGitSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSpringCloudServiceConfigServerGitSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'outboundPublicIpAddresses': ?outboundPublicIpAddresses,
      'requiredNetworkTrafficRules': ?switch (requiredNetworkTrafficRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSpringCloudServiceRequiredNetworkTrafficRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configServerGitSettings: pulumi.decodeOptional(
        map['configServerGitSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudServiceConfigServerGitSetting.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundPublicIpAddresses: pulumi.decodeOptional(
        map['outboundPublicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requiredNetworkTrafficRules: pulumi.decodeOptional(
        map['requiredNetworkTrafficRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudServiceRequiredNetworkTrafficRule.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
