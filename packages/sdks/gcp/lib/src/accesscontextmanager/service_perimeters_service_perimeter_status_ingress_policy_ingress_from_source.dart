// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_ingress_policy_ingress_from_source_psc_endpoint.dart';

class const ServicePerimetersServicePerimeterStatusIngressPolicyIngressFromSource({
  /// An AccessLevel resource name that allows resources outside the ServicePerimeter to be accessed from the inside.
  final pulumi.Input<String?>? accessLevel,

  /// A Private Service Connect endpoint that is allowed to access data outside the perimeter.
  /// The Private Service Connect endpoint may be in any organization, not just the organization that the perimeter is defined in.
  /// Structure is documented below.
  final pulumi.Input<
    ServicePerimetersServicePerimeterStatusIngressPolicyIngressFromSourcePscEndpoint?
  >?
  pscEndpoint,

  /// A Google Cloud resource that is allowed to egress the perimeter.
  /// Requests from these resources are allowed to access data outside the perimeter.
  /// Projects, folders, and organizations are allowed.
  /// Project format: `projects/{project_number}`
  /// Folder format: `folders/{folder_number}`
  /// Organization format: `organizations/{organization_number}`
  /// The resource may be in any Google Cloud organization, not just the
  /// organization that the perimeter is defined in. `*` is not allowed, the
  /// case of allowing all Google Cloud resources only is not supported.
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': ?accessLevel,
      'pscEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimetersServicePerimeterStatusIngressPolicyIngressFromSourcePscEndpoint,
            Map<String, dynamic>
          >(pscEndpoint, (value) => value.toMap()),
      'resource': ?resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeOptionalInput(
        map['accessLevel'],
        pulumi.decodeString,
      ),
      pscEndpoint: pulumi.decodeOptionalObjectInput(
        map['pscEndpoint'],
        ServicePerimetersServicePerimeterStatusIngressPolicyIngressFromSourcePscEndpoint
            .fromMap,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
