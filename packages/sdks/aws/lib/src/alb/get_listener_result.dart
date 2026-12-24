// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action.dart';
import 'get_listener_mutual_authentication.dart';

/// Result data returned by getListener.
class const GetListenerResult({
  final String? alpnPolicy,
  final String? arn,
  final String? certificateArn,
  final List<GetListenerDefaultAction>? defaultActions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? loadBalancerArn,
  final List<GetListenerMutualAuthentication>? mutualAuthentications,
  final int? port,
  final String? protocol,
  final String? region,
  final String? sslPolicy,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alpnPolicy': ?alpnPolicy,
      'arn': ?arn,
      'certificateArn': ?certificateArn,
      'defaultActions': ?switch (defaultActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetListenerDefaultAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'loadBalancerArn': ?loadBalancerArn,
      'mutualAuthentications': ?switch (mutualAuthentications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetListenerMutualAuthentication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'port': ?port,
      'protocol': ?protocol,
      'region': ?region,
      'sslPolicy': ?sslPolicy,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alpnPolicy: pulumi.decodeOptional(map['alpnPolicy'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificateArn: pulumi.decodeOptional(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      defaultActions: pulumi.decodeOptional(
        map['defaultActions'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerDefaultAction.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancerArn: pulumi.decodeOptional(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      mutualAuthentications: pulumi.decodeOptional(
        map['mutualAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerMutualAuthentication.fromMap,
        ),
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sslPolicy: pulumi.decodeOptional(map['sslPolicy'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
