// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceAttachmentsServiceAttachmentConsumerAcceptList({
  /// The number of consumer forwarding rules the consumer project can
  /// create.
  required final pulumi.Input<int> connectionLimit,

  /// The endpoint that is allowed to connect to this service attachment.
  /// Only one of project_id_or_num, networkUrl and endpointUrl may be set.
  required final pulumi.Input<String> endpointUrl,

  /// The network that is allowed to connect to this service attachment.
  /// Only one of projectIdOrNum and networkUrl may be set.
  required final pulumi.Input<String> networkUrl,

  /// A project that is allowed to connect to this service attachment.
  /// Only one of projectIdOrNum and networkUrl may be set.
  required final pulumi.Input<String> projectIdOrNum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionLimit': connectionLimit,
      'endpointUrl': endpointUrl,
      'networkUrl': networkUrl,
      'projectIdOrNum': projectIdOrNum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionLimit: pulumi.decodeInput(
        map['connectionLimit'],
        pulumi.decodeInt,
      ),
      endpointUrl: pulumi.decodeInput(map['endpointUrl'], pulumi.decodeString),
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
      projectIdOrNum: pulumi.decodeInput(
        map['projectIdOrNum'],
        pulumi.decodeString,
      ),
    );
  }
}
