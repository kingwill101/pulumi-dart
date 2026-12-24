// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_load_balancer_attachment.dart';

class const ServiceLoadBalancerAttachment({
  /// Application Load Balancer attachment for a named service endpoint. Creates target groups and
  /// forwarding rules on a caller-managed listener.
  ///
  /// An application configuration must be provided for each entry in the service's
  /// loadBalancerAttachments map.
  required final pulumi.Input<ApplicationLoadBalancerAttachment> application,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'application':
          pulumi.Input.mapInputValue<
            ApplicationLoadBalancerAttachment,
            Map<String, dynamic>
          >(application, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeObjectInput(
        map['application'],
        ApplicationLoadBalancerAttachment.fromMap,
      ),
    );
  }
}
