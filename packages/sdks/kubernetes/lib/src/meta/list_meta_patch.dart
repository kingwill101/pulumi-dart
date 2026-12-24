// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shard_info_patch.dart';

/// ListMeta describes metadata that synthetic resources must have, including lists and various status objects. A resource may have only one of {ObjectMeta, ListMeta}.
class const ListMetaPatch({
  /// continue may be set if the user set a limit on the number of items returned, and indicates that the server has more data available. The value is opaque and may be used to issue another request to the endpoint that served this list to retrieve the next set of available objects. Continuing a consistent list may not be possible if the server configuration has changed or more than a few minutes have passed. The resourceVersion field returned when using this continue value will be identical to the value in the first response, unless you have received this token from an error message.
  final pulumi.Input<String?>? continue_,

  /// remainingItemCount is the number of subsequent items in the list which are not included in this list response. If the list request contained label or field selectors, then the number of remaining items is unknown and the field will be left unset and omitted during serialization. If the list is complete (either because it is not chunking or because this is the last chunk), then there are no more remaining items and this field will be left unset and omitted during serialization. Servers older than v1.15 do not set this field. The intended use of the remainingItemCount is *estimating* the size of a collection. Clients should not rely on the remainingItemCount to be set or to be exact.
  final pulumi.Input<int?>? remainingItemCount,

  /// String that identifies the server's internal version of this object that can be used by clients to determine when objects have changed. Value must be treated as opaque by clients and passed unmodified back to the server. Populated by the system. Read-only. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
  final pulumi.Input<String?>? resourceVersion,

  /// Deprecated: selfLink is a legacy read-only field that is no longer populated by the system.
  final pulumi.Input<String?>? selfLink,

  /// shardInfo is set when the list is a filtered subset of the full collection, as selected by a shard selector on the request. It echoes back the selector so clients can verify which shard they received and merge sharded responses. Clients should not cache sharded list responses as a full representation of the collection.
  ///
  /// This is an alpha field and requires enabling the ShardedListAndWatch feature gate.
  final pulumi.Input<ShardInfoPatch?>? shardInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continue': ?continue_,
      'remainingItemCount': ?remainingItemCount,
      'resourceVersion': ?resourceVersion,
      'selfLink': ?selfLink,
      'shardInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ShardInfoPatch,
            Map<String, dynamic>
          >(shardInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continue_: pulumi.decodeOptionalInput(
        map['continue'],
        pulumi.decodeString,
      ),
      remainingItemCount: pulumi.decodeOptionalInput(
        map['remainingItemCount'],
        pulumi.decodeInt,
      ),
      resourceVersion: pulumi.decodeOptionalInput(
        map['resourceVersion'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      shardInfo: pulumi.decodeOptionalObjectInput(
        map['shardInfo'],
        ShardInfoPatch.fromMap,
      ),
    );
  }
}
