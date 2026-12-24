// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotebookExecutionCustomEnvironmentSpecNetworkSpec({
  /// Enable public internet access for the runtime.
  final pulumi.Input<bool?>? enableInternetAccess,

  /// The name of the VPC that this runtime is in.
  final pulumi.Input<String?>? network,

  /// The name of the subnetwork that this runtime is in.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInternetAccess': ?enableInternetAccess,
      'network': ?network,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInternetAccess: pulumi.decodeOptionalInput(
        map['enableInternetAccess'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
