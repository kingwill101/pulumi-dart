// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the file share configuration where the transport directory fileshare already exists, and user wishes to mount the fileshare as a part of the create infra flow.
class const MountFileShareConfigurationResponse({
  /// The type of file share config.
  /// Expected value is 'Mount'.
  required final pulumi.Input<String> configurationType,

  /// The fileshare resource ID
  required final pulumi.Input<String> id,

  /// The private endpoint resource ID
  required final pulumi.Input<String> privateEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationType': configurationType,
      'id': id,
      'privateEndpointId': privateEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      privateEndpointId: pulumi.decodeInput(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
