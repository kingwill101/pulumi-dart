// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecMountBindOptions({
  /// Bind propagation refers to whether or not mounts created within a given bind-mount or named volume can be propagated to replicas of that mount. See the [docs](https://docs.docker.com/storage/bind-mounts/#configure-bind-propagation) for details. Defaults to `rprivate`
  final pulumi.Input<String?>? propagation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'propagation': ?propagation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propagation: pulumi.decodeOptionalInput(
        map['propagation'],
        pulumi.decodeString,
      ),
    );
  }
}
