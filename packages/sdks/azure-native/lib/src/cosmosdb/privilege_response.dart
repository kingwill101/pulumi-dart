// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'privilege_response_resource.dart';

/// The set of data plane operations permitted through this Role Definition.
class const PrivilegeResponse({
  /// An array of actions that are allowed.
  final pulumi.Input<List<String>?>? actions,

  /// An Azure Cosmos DB Mongo DB Resource.
  final pulumi.Input<PrivilegeResponseResource?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            PrivilegeResponseResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        PrivilegeResponseResource.fromMap,
      ),
    );
  }
}
