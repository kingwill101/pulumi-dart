// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_router_bgp.dart';
import 'get_router_md5_authentication_key.dart';
import 'get_router_param.dart';

/// Result data returned by getRouter.
class const GetRouterResult({
  final List<GetRouterBgp>? bgps,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final bool? encryptedInterconnectRouter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetRouterMd5AuthenticationKey>? md5AuthenticationKeys,
  final String? name,
  final String? nccGateway,
  final String? network,
  final List<GetRouterParam>? params,
  final String? project,
  final String? region,
  final int? routerId,
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgps': ?switch (bgps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouterBgp, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'encryptedInterconnectRouter': ?encryptedInterconnectRouter,
      'id': ?id,
      'md5AuthenticationKeys': ?switch (md5AuthenticationKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouterMd5AuthenticationKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'nccGateway': ?nccGateway,
      'network': ?network,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouterParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'region': ?region,
      'routerId': ?routerId,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgps: pulumi.decodeOptional(
        map['bgps'],
        (value) => pulumi.decodeObjectList(value, GetRouterBgp.fromMap),
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedInterconnectRouter: pulumi.decodeOptional(
        map['encryptedInterconnectRouter'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      md5AuthenticationKeys: pulumi.decodeOptional(
        map['md5AuthenticationKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouterMd5AuthenticationKey.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nccGateway: pulumi.decodeOptional(map['nccGateway'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetRouterParam.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routerId: pulumi.decodeOptional(map['routerId'], pulumi.decodeInt),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
