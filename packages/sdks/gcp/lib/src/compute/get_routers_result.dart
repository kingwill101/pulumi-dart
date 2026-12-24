// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_routers_router.dart';

/// Result data returned by getRouters.
class const GetRoutersResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,
  final String? region,
  final List<GetRoutersRouter>? routers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'project': ?project,
      'region': ?region,
      'routers': ?switch (routers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRoutersRouter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routers: pulumi.decodeOptional(
        map['routers'],
        (value) => pulumi.decodeObjectList(value, GetRoutersRouter.fromMap),
      ),
    );
  }
}
