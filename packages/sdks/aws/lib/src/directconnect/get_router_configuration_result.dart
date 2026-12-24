// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_router_configuration_router.dart';

/// Result data returned by getRouterConfiguration.
class const GetRouterConfigurationResult({
  /// Instructions for configuring your router
  final String? customerRouterConfig,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Router type identifier
  final String? routerTypeIdentifier,

  /// Block of the router type details
  final List<GetRouterConfigurationRouter>? routers,
  final String? virtualInterfaceId,
  final String? virtualInterfaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerRouterConfig': ?customerRouterConfig,
      'id': ?id,
      'region': ?region,
      'routerTypeIdentifier': ?routerTypeIdentifier,
      'routers': ?switch (routers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouterConfigurationRouter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'virtualInterfaceId': ?virtualInterfaceId,
      'virtualInterfaceName': ?virtualInterfaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerRouterConfig: pulumi.decodeOptional(
        map['customerRouterConfig'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routerTypeIdentifier: pulumi.decodeOptional(
        map['routerTypeIdentifier'],
        pulumi.decodeString,
      ),
      routers: pulumi.decodeOptional(
        map['routers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouterConfigurationRouter.fromMap,
        ),
      ),
      virtualInterfaceId: pulumi.decodeOptional(
        map['virtualInterfaceId'],
        pulumi.decodeString,
      ),
      virtualInterfaceName: pulumi.decodeOptional(
        map['virtualInterfaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
