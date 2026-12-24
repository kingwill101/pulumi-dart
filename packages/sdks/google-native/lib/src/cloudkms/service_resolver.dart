// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate.dart';

/// A ServiceResolver represents an EKM replica that can be reached within an EkmConnection.
class const ServiceResolver({
  /// Optional. The filter applied to the endpoints of the resolved service. If no filter is specified, all endpoints will be considered. An endpoint will be chosen arbitrarily from the filtered list for each request. For endpoint filter syntax and examples, see https://cloud.google.com/service-directory/docs/reference/rpc/google.cloud.servicedirectory.v1#resolveservicerequest.
  final pulumi.Input<String?>? endpointFilter,

  /// The hostname of the EKM replica used at TLS and HTTP layers.
  required final pulumi.Input<String> hostname,

  /// A list of leaf server certificates used to authenticate HTTPS connections to the EKM replica. Currently, a maximum of 10 Certificate is supported.
  required final pulumi.Input<List<Certificate>> serverCertificates,

  /// The resource name of the Service Directory service pointing to an EKM replica, in the format `projects/*/locations/*/namespaces/*/services/*`.
  required final pulumi.Input<String> serviceDirectoryService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointFilter': ?endpointFilter,
      'hostname': hostname,
      'serverCertificates':
          pulumi.Input.mapInputValue<
            List<Certificate>,
            List<Map<String, dynamic>>
          >(
            serverCertificates,
            (value) =>
                pulumi.Input.encodeList<Certificate, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceDirectoryService': serviceDirectoryService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointFilter: pulumi.decodeOptionalInput(
        map['endpointFilter'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      serverCertificates: pulumi.decodeInput(
        map['serverCertificates'],
        (value) => pulumi.decodeObjectList(value, Certificate.fromMap),
      ),
      serviceDirectoryService: pulumi.decodeInput(
        map['serviceDirectoryService'],
        pulumi.decodeString,
      ),
    );
  }
}
