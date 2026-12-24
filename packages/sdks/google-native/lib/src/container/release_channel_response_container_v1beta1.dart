// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ReleaseChannel indicates which release channel a cluster is subscribed to. Release channels are arranged in order of risk. When a cluster is subscribed to a release channel, Google maintains both the master version and the node version. Node auto-upgrade defaults to true and cannot be disabled.
class const ReleaseChannelResponseContainerV1beta1({
  /// channel specifies which release channel the cluster is subscribed to.
  required final pulumi.Input<String> channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'channel': channel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
    );
  }
}
