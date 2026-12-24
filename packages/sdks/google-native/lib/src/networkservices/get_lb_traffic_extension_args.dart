// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkservices_v1beta1_get_lb_traffic_extension_args_doc}
/// Arguments for getLbTrafficExtension.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1beta1_get_lb_traffic_extension_args_doc}
class const GetLbTrafficExtensionArgs({
  required final pulumi.Input<String> lbTrafficExtensionId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lbTrafficExtensionId': lbTrafficExtensionId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lbTrafficExtensionId: pulumi.decodeInput(
        map['lbTrafficExtensionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
