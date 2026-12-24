// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_from.dart';
import 'ingress_to.dart';

/// Policy for ingress into ServicePerimeter. IngressPolicies match requests based on `ingress_from` and `ingress_to` stanzas. For an ingress policy to match, both the `ingress_from` and `ingress_to` stanzas must be matched. If an IngressPolicy matches a request, the request is allowed through the perimeter boundary from outside the perimeter. For example, access from the internet can be allowed either based on an AccessLevel or, for traffic hosted on Google Cloud, the project of the source network. For access from private networks, using the project of the hosting network is required. Individual ingress policies can be limited by restricting which services and/or actions they match using the `ingress_to` field.
class const IngressPolicy({
  /// Defines the conditions on the source of a request causing this IngressPolicy to apply.
  final pulumi.Input<IngressFrom?>? ingressFrom,

  /// Defines the conditions on the ApiOperation and request destination that cause this IngressPolicy to apply.
  final pulumi.Input<IngressTo?>? ingressTo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingressFrom':
          ?pulumi.Input.mapOptionalInputValue<
            IngressFrom,
            Map<String, dynamic>
          >(ingressFrom, (value) => value.toMap()),
      'ingressTo':
          ?pulumi.Input.mapOptionalInputValue<IngressTo, Map<String, dynamic>>(
            ingressTo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressFrom: pulumi.decodeOptionalObjectInput(
        map['ingressFrom'],
        IngressFrom.fromMap,
      ),
      ingressTo: pulumi.decodeOptionalObjectInput(
        map['ingressTo'],
        IngressTo.fromMap,
      ),
    );
  }
}
