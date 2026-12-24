// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_ingress_profile_web_app_routing_response.dart';

/// Ingress profile for the container service cluster.
class const ManagedClusterIngressProfileResponse({
  /// App Routing settings for the ingress profile. You can find an overview and onboarding guide for this feature at https://learn.microsoft.com/en-us/azure/aks/app-routing?tabs=default%2Cdeploy-app-default.
  final pulumi.Input<ManagedClusterIngressProfileWebAppRoutingResponse?>?
  webAppRouting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'webAppRouting':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterIngressProfileWebAppRoutingResponse,
            Map<String, dynamic>
          >(webAppRouting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webAppRouting: pulumi.decodeOptionalObjectInput(
        map['webAppRouting'],
        ManagedClusterIngressProfileWebAppRoutingResponse.fromMap,
      ),
    );
  }
}
