// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkservices_v1beta1_get_lb_route_extension_args_doc}
/// Arguments for getLbRouteExtension.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1beta1_get_lb_route_extension_args_doc}
class const GetLbRouteExtensionArgs({
  required final pulumi.Input<String> lbRouteExtensionId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lbRouteExtensionId': lbRouteExtensionId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lbRouteExtensionId: pulumi.decodeInput(
        map['lbRouteExtensionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
