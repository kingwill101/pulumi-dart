import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceInitialReplicationReplica({
  /// The peer instance.
  required final pulumi.Input<String> peerInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'peerInstance': peerInstance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peerInstance: pulumi.decodeInput(
        map['peerInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
