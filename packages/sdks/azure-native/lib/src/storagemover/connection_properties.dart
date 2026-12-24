// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the Connection resource.
class const ConnectionProperties({
  /// A description for the Connection.
  final pulumi.Input<String?>? description,

  /// List of job definitions associated with this connection.
  final pulumi.Input<List<String>?>? jobList,

  /// The PrivateLinkServiceId for the connection.
  required final pulumi.Input<String> privateLinkServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'jobList': ?jobList,
      'privateLinkServiceId': privateLinkServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      jobList: pulumi.decodeOptionalInput(
        map['jobList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateLinkServiceId: pulumi.decodeInput(
        map['privateLinkServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
