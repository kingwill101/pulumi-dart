// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_lication_load_balancer_frontend_lication_load_balancer_frontend_args_doc}
/// The set of arguments for LicationLoadBalancerFrontend.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_lication_load_balancer_frontend_lication_load_balancer_frontend_args_doc}
class const LicationLoadBalancerFrontendArgs({
  /// The ID of the Application Gateway for Containers. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationLoadBalancerId,

  /// The name which should be used for this Application Gateway for Containers Frontend. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Application Gateway for Containers Frontend.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLoadBalancerId': applicationLoadBalancerId,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLoadBalancerId: pulumi.decodeInput(
        map['applicationLoadBalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
