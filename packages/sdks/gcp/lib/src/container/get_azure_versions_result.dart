// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAzureVersions.
class const GetAzureVersionsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,

  /// A list of Azure regions that are available for use with this project and GCP location.
  final List<String>? supportedRegions,

  /// A list of versions available for use with this project and location.
  final List<String>? validVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'supportedRegions': ?supportedRegions,
      'validVersions': ?validVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      supportedRegions: pulumi.decodeOptional(
        map['supportedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validVersions: pulumi.decodeOptional(
        map['validVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
