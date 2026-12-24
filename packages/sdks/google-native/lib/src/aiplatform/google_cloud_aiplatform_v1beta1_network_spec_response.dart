// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network spec.
class const GoogleCloudAiplatformV1beta1NetworkSpecResponse({
  /// Whether to enable public internet access. Default false.
  required final pulumi.Input<bool> enableInternetAccess,

  /// The full name of the Google Compute Engine [network](https://cloud.google.com//compute/docs/networks-and-firewalls#networks)
  required final pulumi.Input<String> network,

  /// The name of the subnet that this instance is in. Format: `projects/{project_id_or_number}/regions/{region}/subnetworks/{subnetwork_id}`
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInternetAccess': enableInternetAccess,
      'network': network,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInternetAccess: pulumi.decodeInput(
        map['enableInternetAccess'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
