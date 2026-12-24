// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_accessible_services_response_accesscontextmanager_v1beta.dart';

/// `ServicePerimeterConfig` specifies a set of Google Cloud resources that describe specific Service Perimeter configuration.
class const ServicePerimeterConfigResponseAccesscontextmanagerV1beta({
  /// A list of `AccessLevel` resource names that allow resources within the `ServicePerimeter` to be accessed from the internet. `AccessLevels` listed must be in the same policy as this `ServicePerimeter`. Referencing a nonexistent `AccessLevel` is a syntax error. If no `AccessLevel` names are listed, resources within the perimeter can only be accessed via Google Cloud calls with request origins within the perimeter. Example: `"accessPolicies/MY_POLICY/accessLevels/MY_LEVEL"`. For Service Perimeter Bridge, must be empty.
  required final pulumi.Input<List<String>> accessLevels,

  /// A list of Google Cloud resources that are inside of the service perimeter. Currently only projects are allowed. Format: `projects/{project_number}`
  required final pulumi.Input<List<String>> resources,

  /// Google Cloud services that are subject to the Service Perimeter restrictions. Must contain a list of services. For example, if `storage.googleapis.com` is specified, access to the storage buckets inside the perimeter must meet the perimeter's access restrictions.
  required final pulumi.Input<List<String>> restrictedServices,

  /// Google Cloud services that are not subject to the Service Perimeter restrictions. Deprecated. Must be set to a single wildcard "*". The wildcard means that unless explicitly specified by "restricted_services" list, any service is treated as unrestricted.
  required final pulumi.Input<List<String>> unrestrictedServices,

  /// Beta. Configuration for APIs allowed within Perimeter.
  required final pulumi.Input<
    VpcAccessibleServicesResponseAccesscontextmanagerV1beta
  >
  vpcAccessibleServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevels': accessLevels,
      'resources': resources,
      'restrictedServices': restrictedServices,
      'unrestrictedServices': unrestrictedServices,
      'vpcAccessibleServices':
          pulumi.Input.mapInputValue<
            VpcAccessibleServicesResponseAccesscontextmanagerV1beta,
            Map<String, dynamic>
          >(vpcAccessibleServices, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevels: pulumi.decodeInput(
        map['accessLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restrictedServices: pulumi.decodeInput(
        map['restrictedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unrestrictedServices: pulumi.decodeInput(
        map['unrestrictedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcAccessibleServices: pulumi.decodeObjectInput(
        map['vpcAccessibleServices'],
        VpcAccessibleServicesResponseAccesscontextmanagerV1beta.fromMap,
      ),
    );
  }
}
