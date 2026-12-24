// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterApiServerProfile({
  /// The IP Address the Ingress Profile is associated with.
  final pulumi.Input<String?>? ipAddress,

  /// The URL the API Server Profile is associated with.
  final pulumi.Input<String?>? url,

  /// Cluster API server visibility. Supported values are `Public` and `Private`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'url': ?url,
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
