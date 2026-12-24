// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MulticastDomainConnectionConfig({
  /// The VPC connection type.
  /// Possible values:
  /// NCC
  /// SAME_VPC
  required final pulumi.Input<String> connectionType,

  /// The resource name of the
  /// [NCC](https://cloud.google.com/network-connectivity-center) hub.
  /// Use the following format:
  /// `projects/{project}/locations/global/hubs/{hub}`.
  final pulumi.Input<String?>? nccHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': connectionType,
      'nccHub': ?nccHub,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      nccHub: pulumi.decodeOptionalInput(map['nccHub'], pulumi.decodeString),
    );
  }
}
