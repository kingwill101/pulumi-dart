// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigInitializationAction({
  /// The script to be executed during initialization of the cluster.
  /// The script must be a GCS file with a gs:// prefix.
  required final pulumi.Input<String> script,

  /// The maximum duration (in seconds) which `script` is
  /// allowed to take to execute its action. GCP will default to a predetermined
  /// computed value if not set (currently 300).
  ///
  /// - - -
  final pulumi.Input<int?>? timeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'script': script, 'timeoutSec': ?timeoutSec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      timeoutSec: pulumi.decodeOptionalInput(
        map['timeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
