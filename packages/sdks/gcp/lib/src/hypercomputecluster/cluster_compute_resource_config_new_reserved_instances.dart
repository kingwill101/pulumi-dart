// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterComputeResourceConfigNewReservedInstances({
  /// (Optional, Beta)
  /// A list of network tags to attach to the VM instances.
  /// A maximum of 64 network tags are allowed.
  final pulumi.Input<List<String>?>? networkTags,

  /// Name of the reservation from which VM instances should be created, in the
  /// format `projects/{project}/zones/{zone}/reservations/{reservation}`.
  final pulumi.Input<String?>? reservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkTags': ?networkTags,
      'reservation': ?reservation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTags: pulumi.decodeOptionalInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reservation: pulumi.decodeOptionalInput(
        map['reservation'],
        pulumi.decodeString,
      ),
    );
  }
}
