// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomaticClusterApiServerAccess({
  /// Set of authorized IP ranges to allow access to API server, e.g. ["198.51.100.0/24"].
  final pulumi.Input<List<String>?>? authorizedIpRanges,

  /// The ID of the Subnet where the API server endpoint is delegated to. Is required for bring your own networking.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedIpRanges': ?authorizedIpRanges,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedIpRanges: pulumi.decodeOptionalInput(
        map['authorizedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
